const re = /^[a-z0-9._%+-]+@students\.undip\.ac\.id$/i;

console.log(re.test("devano@students.undip.ac.id"));   // true
console.log(re.test("devano@gmail.com"));            // false

//atau

const domain = "students.undip"

const re2 = new RegExp("@" + domain + "[.]" + "ac[.]id$");

console.log(re2.test("devano@students.undip.ac.id"));   // true
console.log(re2.test("devano@gmail.com"));            // false