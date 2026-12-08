// Course filter on the home page
document.querySelectorAll('.filter').forEach(function (button) {
  button.addEventListener('click', function () {
    var course = button.dataset.course;
    document.querySelectorAll('.filter').forEach(function (b) {
      b.classList.toggle('is-active', b === button);
    });
    var visible = 0;
    document.querySelectorAll('.post-list li').forEach(function (item) {
      var show = course === 'all' || item.dataset.course === course;
      item.hidden = !show;
      if (show) visible++;
    });
    var empty = document.querySelector('.empty-filter');
    if (empty) empty.hidden = visible > 0;
  });
});
