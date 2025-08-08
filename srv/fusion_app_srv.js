const cds = require("@sap/cds");
module.exports = cds.service.impl(async function (srv) {
    const { Fushion_Items } = cds.entities;

    srv.on('boostprice', async (req) => {
        const { id } = req.params[0]  // Accept either key name
      
        const itemId = id 
        if (!itemId) return req.error(400, 'Missing ID from request');
      
        const tx = cds.transaction(req);
      
        const item = await tx.run(
          SELECT.one.from(Fushion_Items).where({ id: itemId })
        );
      
        if (!item) return req.error(404, `Item with ID ${itemId} not found.`);
      
        const currentPrice = parseFloat(item.price || '0');
        const boostedPrice = (currentPrice * 2.553).toFixed(2);
      
        await tx.run(
          UPDATE(Fushion_Items).set({ price: boostedPrice }).where({ id: itemId })
        );
      
        return await tx.run(
            SELECT.one.from(Fushion_Items).where({ id: itemId })
          );
      });



    srv.on("isAvaible", async (req) => {
        //req.info('This is Zouhair ');
        const {ID,id } = req.params[0] || {};
        const itemId = id || ID;
        const var_y = 'Y';
        const tx = cds.transaction(req);
      
        const item = await tx.run(
          SELECT.one.from(Fushion_Items).where({ id: itemId })
        );        

        await tx.run(
            UPDATE(Fushion_Items).set({ isAvaible: var_y }).where({ id: itemId })
        )
        return await tx.run(
            SELECT.one.from(Fushion_Items).where({ id: itemId })
          );

    });
    srv.on("boost2", async (req) => {
        //console.log("🚀 [file: service.js] [ga_op_calculate] ~ req.params:", req.params);
        req.info('This is Zouhair ');
    });
    srv.on("boost3", async (req) => {
        //console.log("🚀 [file: service.js] [ga_op_calculate] ~ req.params:", req.params);
        req.info('This is Zouhair ');
    });
    srv.on("boost4", async (req) => {
        //console.log("🚀 [file: service.js] [ga_op_calculate] ~ req.params:", req.params);
        req.info('This is Zouhair ');
    });
    srv.on("boost5", async (req) => {
        //console.log("🚀 [file: service.js] [ga_op_calculate] ~ req.params:", req.params);
        req.info('This is Zouhair ');
    });
});