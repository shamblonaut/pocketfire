const deleteForm = document.getElementById("delete-form");
deleteForm.addEventListener("submit", (event) => {
  event.preventDefault();
  fetch(deleteForm.action, { method: "DELETE" })
    .then((response) => {
      if (!response.ok) throw new Error("Could not delete resource");
      window.location.href = document.referrer || "/";
    })
    .catch((error) => {
      alert(error.message);
      console.error(error);
    });
});
