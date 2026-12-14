
const readline = require("readline");

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
});

rl.question("Entrez le montant HT : ", (saisie) => {
    const montantHT = parseFloat(saisie);

    if (isNaN(montantHT) || montantHT < 0) {
        console.log("Montant invalide.");
    } else {
        let tauxRemise = 0;

        if (montantHT < 100) {
            tauxRemise = 0;
        } else if (montantHT < 500) {
            tauxRemise = 0.05;
        } else {
            tauxRemise = 0.10;
        }

        const remise = montantHT * tauxRemise;
        const netHT = montantHT - remise;
        const tva = netHT * 0.20;
        const ttc = netHT + tva;

        console.log("Remise : " + remise.toFixed(2) + " €");
        console.log("Net HT : " + netHT.toFixed(2) + " €");
        console.log("TVA : " + tva.toFixed(2) + " €");
        console.log("Montant TTC : " + ttc.toFixed(2) + " €");
    }

    rl.close();
});
