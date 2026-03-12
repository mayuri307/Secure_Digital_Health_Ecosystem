function validate(){

let u=document.forms[0]["username"].value;
let p=document.forms[0]["password"].value;

if(u.length<4){
alert("Username must be at least 4 characters");
return false;
}

if(p.length<6){
alert("Password must be at least 6 characters");
return false;
}

return true;
}

function simulateAttack(){

let messages=[
"Unauthorized login attempt detected",
"Multiple password failures",
"Suspicious IP activity",
"SQL Injection attempt blocked"
];

let msg=messages[Math.floor(Math.random()*messages.length)];

let li=document.createElement("li");

li.innerText=msg;

document.getElementById("attackList").prepend(li);

}

setInterval(simulateAttack,5000);