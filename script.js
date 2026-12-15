const recipes = [
  {name:'Cupcake fraise',emoji:'🧁',desc:'Un petit gâteau moelleux coiffé d’une crème à la fraise.',time:'35 min',ingredients:['150 g de farine','100 g de sucre','2 œufs','100 g de beurre mou','1 c. à café de levure','Quelques fraises'],steps:['Préchauffe le four à 180 °C.','Mélange le beurre et le sucre, puis ajoute les œufs.','Incorpore la farine et la levure. Répartis dans des caissettes.','Fais cuire 18 minutes. Laisse refroidir puis décore avec les fraises.']},
  {name:'Tarte aux pommes',emoji:'🥧',desc:'Une tarte dorée aux pommes avec une pointe de cannelle.',time:'50 min',ingredients:['1 pâte brisée','3 pommes','2 c. à soupe de sucre','1 c. à café de cannelle','20 g de beurre'],steps:['Préchauffe le four à 180 °C.','Étale la pâte dans un moule et pique le fond avec une fourchette.','Dispose les pommes en fines tranches. Saupoudre de sucre et de cannelle.','Ajoute quelques noisettes de beurre et fais cuire 35 minutes.']},
  {name:'Brownie chocolat',emoji:'🍫',desc:'Un brownie fondant au chocolat et aux éclats de noix.',time:'40 min',ingredients:['200 g de chocolat noir','120 g de beurre','120 g de sucre','3 œufs','80 g de farine','Une poignée de noix'],steps:['Préchauffe le four à 180 °C.','Fais fondre le chocolat avec le beurre.','Ajoute le sucre, les œufs puis la farine et les noix.','Verse dans un moule et enfourne 22 à 25 minutes.']},
  {name:'Cheesecake pêche',emoji:'🍑',desc:'Un cheesecake frais et crémeux, garni de pêches.',time:'1 h + repos',ingredients:['150 g de biscuits','60 g de beurre fondu','300 g de fromage frais','80 g de sucre','20 cl de crème','2 pêches'],steps:['Écrase les biscuits et mélange-les au beurre fondu. Tasse au fond d’un moule.','Fouette le fromage frais avec le sucre et la crème.','Verse la crème sur la base et réfrigère au moins 4 heures.','Ajoute les pêches en tranches juste avant de servir.']},
  {name:'Gâteau framboise',emoji:'🍰',desc:'Un gâteau léger, parfumé au citron et aux framboises.',time:'45 min',ingredients:['180 g de farine','120 g de sucre','2 œufs','1 yaourt nature','1 citron','125 g de framboises'],steps:['Préchauffe le four à 180 °C.','Mélange le yaourt, le sucre, les œufs et le jus de citron.','Ajoute la farine, puis incorpore délicatement les framboises.','Verse dans un moule et fais cuire 30 minutes.']},
  {name:'Gâteau tout rose',emoji:'🎂',desc:'Un gâteau tendre avec une crème douce à la vanille.',time:'55 min',ingredients:['180 g de farine','120 g de sucre','2 œufs','100 g de beurre','1 c. à café de levure','100 g de crème vanillée'],steps:['Préchauffe le four à 180 °C.','Bats le beurre et le sucre, puis ajoute les œufs.','Ajoute la farine et la levure. Verse dans un moule beurré.','Fais cuire 30 minutes. Laisse refroidir et nappe de crème vanillée.']},
  {name:'Donuts maison',emoji:'🍩',desc:'Des donuts tout doux à décorer avec ton glaçage préféré.',time:'1 h 30',ingredients:['250 g de farine','10 cl de lait tiède','1 œuf','30 g de sucre','30 g de beurre mou','1 sachet de levure boulangère'],steps:['Mélange la levure avec le lait tiède et le sucre. Laisse reposer 10 minutes.','Ajoute la farine, l’œuf et le beurre. Pétris puis laisse lever 1 heure.','Forme des anneaux et laisse lever encore 20 minutes.','Fais dorer à la poêle dans un peu d’huile, puis décore.']},
  {name:'Sundae fraise',emoji:'🍨',desc:'Une coupe glacée à la vanille avec coulis et fruits rouges.',time:'15 min',ingredients:['4 boules de glace vanille','150 g de fraises','2 c. à soupe de sucre','Un peu de crème fouettée','Quelques vermicelles'],steps:['Écrase la moitié des fraises avec le sucre pour faire le coulis.','Coupe le reste des fraises en morceaux.','Dans une coupe, dépose la glace, les fraises et le coulis.','Ajoute la crème fouettée et les vermicelles. Sers tout de suite !']}
];

const grid = document.querySelector('#recipes');
const dialog = document.querySelector('#recipe-dialog');
const detail = document.querySelector('#recipe-detail');
recipes.forEach((recipe) => {
  const card = document.createElement('button');
  card.className = 'card';
  card.type = 'button';
  card.innerHTML = `<span class="dessert" aria-hidden="true">${recipe.emoji}</span><h2>${recipe.name}</h2><p>${recipe.desc}</p>`;
  card.addEventListener('click', () => {
    detail.innerHTML = `<div class="modal-emoji">${recipe.emoji}</div><h2>${recipe.name}</h2><p class="time">⏱ ${recipe.time}</p><h3>Ingrédients</h3><ul>${recipe.ingredients.map(item => `<li>${item}</li>`).join('')}</ul><h3>Préparation</h3><ol>${recipe.steps.map(step => `<li>${step}</li>`).join('')}</ol>`;
    dialog.showModal();
  });
  grid.append(card);
});
document.querySelector('.close').addEventListener('click', () => dialog.close());
dialog.addEventListener('click', event => { if (event.target === dialog) dialog.close(); });
