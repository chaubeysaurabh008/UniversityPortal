/**
 * 
 */
var images=[

"images/banner1.jpg",

"images/banner2.jpg",

"images/banner3.jpg"

];

var i=0;

setInterval(function(){

i++;

if(i==3){

i=0;

}

document
.getElementById(
"slider")
.src=images[i];

},2000);