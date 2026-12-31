const dialog = document.querySelector("dialog");
const content = dialog.querySelector(".dialog-content");

document.querySelectorAll(".card").forEach(card => {
  card.onclick = () => {
    content.querySelector("img").src = card.querySelector("img").src;
    dialog.querySelector("strong").textContent = card.textContent.trim();
    dialog.showModal();
    content.scrollTop = 0;
  };
});

dialog.addEventListener("click", event => {
  if (event.target === dialog) dialog.close();
});