// script básico: filtro de busca para os cards
document.addEventListener('DOMContentLoaded', function () {
  const input = document.getElementById('procura');
  const cards = Array.from(document.querySelectorAll('main .card'));

  if (!input) return;
  input.addEventListener('input', function () {
    const q = input.value.trim().toLowerCase();
    cards.forEach(card => {
      const title = card.querySelector('h2')?.textContent.toLowerCase() || '';
      card.style.display = title.includes(q) ? '' : 'none';
    });
  });
});
