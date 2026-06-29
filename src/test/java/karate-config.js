function fn() {
var env = karate.env; // get system property 'karate.env' karate.log('karate.env system property was:', env);
if (!env) {
env = 'dev';
}

// Print complete request and response in console/logs
karate.configure('logPrettyRequest', true);
karate.configure('logPrettyResponse', true);

var config = {
env: env,
myVarName: 'hello karate',
baseUrl: 'https://gorest.co.in',
tokenID: 'ca4ea4749b765ee8c9bc5f6c9afcfbe40d212f4972003e7ff7a3b3bfdd17c73e'
}

if (env == 'dev') {
// customize
// e.g. config.foo = 'bar';
} else if (env == 'e2e') {
// customize
}
return config;
}