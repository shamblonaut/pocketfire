const putForm = document.getElementById("put-form");

putForm.addEventListener("submit", (event) => {
  event.preventDefault();

  const password = prompt("Enter the admin password to proceed:");
  if (!password) return;

  fetch(putForm.action, {
    method: "PUT",
    headers: {
      "Content-Type": "application/json",
      "Admin-Password": password,
    },
    body: JSON.stringify(Object.fromEntries(new FormData(putForm))),
  })
    .then((response) => {
      if (response.status === 401) {
        throw new Error("Wrong password!");
      } else if (!response.ok) {
        throw new Error("Could not update resource");
      }

      window.location.href = putForm.action;
    })
    .catch((error) => {
      alert(error.message);
      console.error(error);
    });
});
