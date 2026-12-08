// Course filter on the home page
document.querySelectorAll('.filter').forEach(function (button) {
  button.addEventListener('click', function () {
    var course = button.dataset.course;
    document.querySelectorAll('.filter').forEach(function (b) {
      b.classList.toggle('is-active', b === button);
    });
    document.querySelectorAll('.post-list li').forEach(function (item) {
      item.hidden = course !== 'all' && item.dataset.course !== course;
    });
  });
});
