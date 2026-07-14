const deleteForm = document.getElementById("delete-form");
deleteForm.addEventListener("submit", (event) => {
  event.preventDefault();

  const password = prompt("Enter the admin password to proceed:");
  if (!password) return;

  fetch(deleteForm.action, {
    method: "DELETE",
    headers: {
      "Admin-Password": password,
    },
  })
    .then((response) => {
      if (response.status === 401) {
        throw new Error("Wrong password!");
      } else if (!response.ok) {
        throw new Error("Could not delete resource");
      }

      window.location.href = document.referrer || "/";
    })
    .catch((error) => {
      alert(error.message);
      console.error(error);
    });
});
