document.querySelector(".fly-clean-photo").style.backgroundImage="url("+document.querySelector("#home img").getAttribute("src")+")";
const b=document.querySelector('.menu'),n=document.querySelector('nav');
b.onclick=()=>b.setAttribute('aria-expanded',n.classList.toggle('open'));
n.onclick=e=> {
  if(e.target.tagName==='A') {
    e.preventDefault();
    document.querySelector('#m-'+e.target.hash.slice(1)).scrollIntoView();
    n.classList.remove('open');
    b.setAttribute('aria-expanded','false')
  }
};
document.querySelector('.live-sub').addEventListener('submit',e=> {
  e.preventDefault();
  document.querySelector('.sub-status').textContent='Подписка пока не подключена.'
});
document.querySelectorAll('.video-play').forEach(b=>b.onclick=()=> {
  const screen=b.closest('.video-screen');
  if(location.protocol==='file:') {
    screen.querySelector('span').textContent='Запустите сайт через START.bat';
    return;
  }
  const f=document.createElement('iframe');
  f.title='Психогенератор — видео';
  f.allow='autoplay; encrypted-media; picture-in-picture; fullscreen';
  f.allowFullscreen=true;
  f.referrerPolicy='strict-origin-when-cross-origin';
  f.src='https://www.youtube.com/embed/rF670PQmy8w?autoplay=1&playsinline=1&rel=0&origin='+encodeURIComponent(location.origin);
  screen.classList.add('playing');
  screen.replaceChildren(f);
});
