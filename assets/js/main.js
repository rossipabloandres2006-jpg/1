// Topic filter on the home page
document.querySelectorAll('.filter').forEach(function (button) {
  button.addEventListener('click', function () {
    var topic = button.dataset.topic;
    document.querySelectorAll('.filter').forEach(function (b) {
      b.classList.toggle('is-active', b === button);
    });
    var visible = 0;
    document.querySelectorAll('.post-list li').forEach(function (item) {
      var show = topic === 'all' || item.dataset.topics.split(' ').indexOf(topic) !== -1;
      item.hidden = !show;
      if (show) visible++;
    });
    document.querySelector('.empty').hidden = visible > 0;
  });
});

// Random tricky question card
(function () {
  var dataEl = document.getElementById('questions-data');
  if (!dataEl) return;
  var data = JSON.parse(dataEl.textContent);
  var questions = data.posts.concat((data.extra || []).map(function (item) {
    return { q: item.question, topic: item.topic, url: null };
  }));
  if (!questions.length) return;

  var text = document.getElementById('rq-text');
  var topic = document.getElementById('rq-topic');
  var link = document.getElementById('rq-link');
  var last = -1;

  function show() {
    var i;
    do { i = Math.floor(Math.random() * questions.length); } while (questions.length > 1 && i === last);
    last = i;
    var item = questions[i];
    text.classList.add('fading');
    setTimeout(function () {
      text.textContent = item.q;
      topic.textContent = item.topic || '';
      topic.className = 'tag tag-' + (item.topic || '');
      link.hidden = !item.url;
      if (item.url) link.href = item.url;
      text.classList.remove('fading');
    }, last === -1 ? 0 : 200);
  }

  document.getElementById('rq-next').addEventListener('click', show);
  show();
})();
