/// @description toggle(variable,cond1,cond2,....)
/// @param variable

//Initialize variables
var vari, cond1, cond2;
vari = argument[0];

//Assume conditions?
if(argument_count > 1){
    for(var i = 0; i < (floor(argument_count - 1) / 2); i++){
        cond1[i] = argument[2*i + 1];
        cond2[i] = argument[2*i + 2];
    }
}
else{
    cond1[0] = true;
    cond2[0] = false;
}

for(var i = 0; i < array_length_1d(cond1); i++){
    if(vari == cond1[i]){
        return cond2[i];
    }
    else if(vari == cond2[i]){
        return cond1[i];
    }
}

return argument[0];