git config -- global user.name "Kadriu Verona"
git config -- global user.email "v.kadriu@ifc-campus.fr
git utulise ses info pour identifier l'auteur de chaque commit 
la commande qui active c'est git config --list
la configuration --global est pour tous les depots de l'utulisateur et celle locale est uniquement au depot actuel 
git config --global init.defaultbranch main elle permet de definir main comme branche pour les futurs depots
git init,cette commande elle initialise le depot git et cree le dossier caché .git la raison pour la quelle il ne faut pas supp c"est que elle contient l'historique et les info du depot 
untracked: fichier non suivi par git
modified : fichier modifier 
staged: fichier ajoute a la zone de preparation 
le role de git add c'est d'ajouter les modifications dans la zone de preparation 
git add reponses.md=ajoute uniquement ce fichier
git add . ajoute des modifications du dossier acutel des sous dossiers 
git commit -m 'ajout des reponses de l'exercice 1" pour comprendre les modifications enregistrées
git add README.md git commit -m 'modification du README"
la commande add prepare la modification et commit enregistre dans l'historique
si aucun fichier n'est dans la zone de prep git refuse de cree le commit et indique qu'il n'y a rien a valider 
git branch affiche les branches locales et l'asterisque* la branche actuelle 
fichier index: fichier modifié et déja ajouté a la zone de preparation (staged)
style.css: fichier modifié mais pas encore ajouté (modified)
script.js:nouveau fichier non suivi (untracked
pour enregistrer les trois fichiers dans le meme commit on fait git add index.html style.css script.js
git commit -m 'ajout des modification'
c'est la commande git log --oneline
)