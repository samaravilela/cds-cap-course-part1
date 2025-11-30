 const mysrv = function(srv){
    srv.on('myFunction', (req,res)=> {
    return "Welcome"; 
  });
 }

 module.exports = mysrv