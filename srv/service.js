const cds = require('@sap/cds');
module.exports = cds.service.impl(async function() {
    const bp = await cds.connect.to('outbounddelivery');    
    this.on('READ', 'abb', async req => {        
        return bp.run(req.query);      
    });
    const ap = await cds.connect.to('SALESORDER');    
    this.on('READ', 'back', async req => {        
        return ap.run(req.query);      
    });
});