// Comprobación local y de solo lectura para el formato histórico de Sideral.
const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');

const root = path.resolve(__dirname, '..');
function file(...parts) {
    const name = path.resolve(root, ...parts.map(p => p.replaceAll('\\', '/')));
    assert.ok(name.startsWith(root + path.sep), 'Ruta fuera del proyecto');
    return name;
}
function requireFile(name) {
    assert.ok(fs.statSync(name, { throwIfNoEntry: false })?.isFile(), 'Falta ' + path.relative(root, name));
}
function readJSON(name) {
    requireFile(name);
    return JSON.parse(fs.readFileSync(name, 'utf8'));
}
function sameIds(actual, expected, label) {
    assert.deepEqual([...actual].sort(), [...expected].sort(), label);
}

// Estas cinco referencias ya carecían de archivo en la copia histórica.
const absentRoomFiles = new Set([
    file('rooms/inicializar/RoomCreationCode.gml'),
    file('rooms/rm_menu/RoomCreationCode.gml'),
    file('rooms/rm_menu/InstanceCreationCode_inst_3BCD83DC.gml'),
    file('rooms/rm_nivel_1/InstanceCreationCode_inst_CDD2E122.gml'),
    file('rooms/rm_nivel_2/InstanceCreationCode_inst_71B0866E.gml'),
]);
function checkGML(source, knownGap = absentRoomFiles.has(source)) {
    if (knownGap && !fs.existsSync(source)) {
        console.warn('Aviso histórico. Falta ' + path.relative(root, source));
        warnings++;
    } else requireFile(source);
}

const project = readJSON(file('Sideral pre-alfa(GM2) - 20-05-16.yyp'));
const entries = project.resources;
const types = new Map(entries.map(({ Key, Value }) => [Key, Value.resourceType]));
assert.equal(types.size, entries.length, 'Identificadores duplicados');
const scripts = entries.filter(e => e.Value.resourceType === 'GMScript');
sameIds(project.script_order, scripts.map(e => e.Key), 'Orden de scripts incompleto o duplicado');

// GameMaker guarda las opciones heredadas como deltas fuera de resources.
for (const { Key, Value } of project.parentProject.alteredResources) {
    types.set(Key, Value.resourceType);
    const base = path.parse(file(Value.resourcePath));
    for (const delta of Value.configDeltas) requireFile(file(base.dir, delta, base.name + '.' + delta + '.yy'));
}

const events = ['Create', 'Destroy', 'Alarm', 'Step', 'Collision', 'Keyboard', 'Mouse', 'Other', 'Draw', 'KeyPress', 'KeyRelease'];
let eventCount = 0, instanceCount = 0, frameCount = 0, warnings = 0;
for (const { Key, Value } of entries) {
    const metadata = file(Value.resourcePath);
    const base = path.parse(metadata);
    const resource = readJSON(metadata);
    assert.equal(resource.id, Key, Value.resourcePath);
    assert.equal(resource.modelName, Value.resourceType, Value.resourcePath);
    const asset = (...parts) => file(base.dir, ...parts);
    switch (resource.modelName) {
        case 'GMFolder':
            for (const id of resource.children) assert.ok(types.has(id), 'Referencia desconocida en ' + base.name);
            break;
        case 'GMScript':
            checkGML(asset(base.name + '.gml'), Key === 'be1cf1aa-fc7a-47d3-aba7-6e6f8bd4802a');
            break;
        case 'GMObject':
            for (const event of resource.eventList) {
                assert.equal(event.m_owner, Key, base.name);
                const collision = event.eventtype === 4;
                if (collision) assert.equal(types.get(event.collisionObjectId), 'GMObject', base.name);
                requireFile(asset(events[event.eventtype] + '_' + (collision ? event.id : event.enumb) + '.gml'));
                eventCount++;
            }
            break;
        case 'GMRoom': {
            if (resource.creationCodeFile) checkGML(asset(resource.creationCodeFile));
            const instances = resource.layers.flatMap(layer => layer.instances ?? []);
            sameIds(resource.instanceCreationOrderIDs, instances.map(i => i.id), base.name);
            for (const instance of instances) {
                assert.equal(types.get(instance.objId), 'GMObject', base.name);
                if (instance.creationCodeFile) checkGML(asset(instance.creationCodeFile));
                instanceCount++;
            }
            break;
        }
        case 'GMSprite':
            for (const frame of resource.frames) {
                requireFile(asset(frame.id + '.png'));
                for (const image of frame.images) requireFile(asset('layers', frame.id, image.LayerId + '.png'));
                frameCount++;
            }
            break;
        case 'GMSound':
            assert.ok(['mp3', 'wav', 'ogx'].some(ext => fs.statSync(asset(base.name + '.' + ext), { throwIfNoEntry: false })?.isFile()), base.name);
            break;
        case 'GMFont':
            requireFile(asset(base.name + '.png'));
            break;
        case 'GMShader':
            requireFile(asset(base.name + '.vsh'));
            requireFile(asset(base.name + '.fsh'));
            break;
    }
}
console.log(entries.length, 'recursos,', scripts.length, 'scripts,', eventCount, 'eventos,', instanceCount, 'instancias,', frameCount, 'fotogramas y', warnings, 'avisos.');
if (warnings && process.argv.includes('--strict')) process.exitCode = 1;
