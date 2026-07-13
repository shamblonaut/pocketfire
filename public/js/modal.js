document.addEventListener("DOMContentLoaded", () => {
  const filterButton = document.querySelector(".filter-btn");
  const modalOverlay = document.querySelector(".modal-overlay");
  const modal = document.querySelector(".modal");
  const closeButton = document.querySelector(".close-btn");

  let bodyScroll = 0;

  function openModal() {
    bodyScroll = window.scrollY;
    document.body.style.position = "fixed";
    document.body.style.top = `-${bodyScroll}px`;
    document.body.style.width = "100%";
    modalOverlay.style.display = "flex";
  }

  function closeModal() {
    document.body.style.position = "";
    document.body.style.top = "";
    document.body.style.width = "";
    window.scrollTo(0, bodyScroll);
    modalOverlay.style.display = "none";
  }

  filterButton.addEventListener("click", openModal);
  modalOverlay.addEventListener("click", closeModal);
  modal.addEventListener("click", (event) => event.stopPropagation());
  closeButton.addEventListener("click", closeModal);
});
