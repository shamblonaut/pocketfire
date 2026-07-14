const putForm = document.getElementById("put-form");

putForm.addEventListener("submit", (event) => {
  event.preventDefault();
  fetch(putForm.action, {
    method: "PUT",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(Object.fromEntries(new FormData(putForm))),
  })
    .then((response) => {
      if (!response.ok) throw new Error("Could not update resource");
      window.location.href = putForm.action;
    })
    .catch((error) => {
      alert(error.message);
      console.error(error);
    });
});
