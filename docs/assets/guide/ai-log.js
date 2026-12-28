(() => {
  const app = document.querySelector('.ai-guide');
  const stages = app.querySelectorAll('[data-stage]');
  function show(target) {
    for (const item of stages) {
      const active = target === item;
      item.setAttribute('aria-pressed', String(active));
      document.getElementById(item.dataset.stage).hidden = !active;
    }
  }
  for (const item of stages) item.addEventListener('click', () => show(item));
  show(stages[0]);

  const modal = document.getElementById('panel-preview');
  for (const shot of app.querySelectorAll('[data-shot]')) {
    shot.addEventListener('click', event => {
      if (!modal.showModal || event.ctrlKey || event.metaKey || event.shiftKey) return;
      event.preventDefault();
      const image = modal.querySelector('img');
      image.src = modal.querySelector('a').href = shot.href;
      image.alt = shot.dataset.shot === 'call'
        ? 'Analysis Log comparing the requested limits in events 5 and 1'
        : 'Analysis Log comparing the layer counts in events 7 and 3';
      modal.showModal();
    });
  }
  modal.addEventListener('click', e => {
    if (e.target !== modal) return;
    const b = modal.getBoundingClientRect();
    if (e.clientX < b.left || e.clientX > b.right || e.clientY < b.top || e.clientY > b.bottom) modal.close();
  });

  const prompt = document.getElementById('prompt');
  const tasks = app.querySelectorAll('[data-task]');
  const examples = {draft: prompt.textContent, run: document.getElementById('run-request').content.textContent};
  for (const task of tasks) task.addEventListener('click', () => {
    for (const item of tasks) item.setAttribute('aria-pressed', String(task === item));
    for (const hint of app.querySelectorAll('[data-hint]')) hint.hidden = hint.dataset.hint !== task.dataset.task;
    prompt.textContent = examples[task.dataset.task];
    app.querySelector('[data-copy=prompt]').textContent = 'Copy prompt';
  });

  for (const button of app.querySelectorAll('[data-copy]')) {
    const node = document.getElementById(button.dataset.copy);
    const label = button.textContent;
    button.setAttribute('aria-live','polite');
    let timer;
    button.addEventListener('click', async () => {
      clearTimeout(timer);
      let copied = false;
      try {
        await navigator.clipboard.writeText(node.textContent);
        copied = true;
      } catch {
        const selection = window.getSelection();
        selection.removeAllRanges();
        selection.selectAllChildren(node);
        try { copied = document.execCommand('copy'); } catch {}
        if (copied) selection.removeAllRanges();
      }
      button.textContent = copied ? 'Copied' : 'Copy selected text';
      timer = setTimeout(() => {button.textContent = label}, 2300);
    });
  }
})();
