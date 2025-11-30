const cds = require('@sap/cds');

module.exports = srv => {
    srv.on('getHighestSalary',async ()=>{
        try{
            const {worker} = cds.entities('india.db.master');
            //fetch the worker with highest salary
            const highestSalaryWorker = await cds.run(SELECT.one `salaryAmount as highestSalary` 
            .from(worker)
            .orderBy `salaryAmount DESC`
        );

        if( highestSalaryWorker){
            return highestSalaryWorker.highestSalary;
        } else {
            return null;
        }
        }catch (error){
            console.error('Error fetching highest Salary:' , error);
            return null;
        }
    })
}