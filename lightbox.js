const lightbox = document.getElementById('lightbox');
const lightboxImg = lightbox.querySelector('img');
const lightboxCaption = document.getElementById('lightbox-caption');
const lightboxItems = document.querySelectorAll('.lightbox-item');
let currentIndex = 0;

function openLightbox(index) {
    const item = lightboxItems[index];
    lightboxImg.src = item.href;
    lightboxCaption.textContent = item.getAttribute('data-title');
    currentIndex = index;
    lightbox.style.display = 'flex';
}

function closeLightbox() {
    lightbox.style.display = 'none';
}

function navigateLightbox(direction) {
    currentIndex = (currentIndex + direction + lightboxItems.length) % lightboxItems.length;
    openLightbox(currentIndex);
}

lightboxItems.forEach((item, index) => {
    item.addEventListener('click', (e) => {
        e.preventDefault();
        openLightbox(index);
    });
});

document.getElementById('close-lightbox').addEventListener('click', closeLightbox);
document.getElementById('prev-lightbox').addEventListener('click', () => navigateLightbox(-1));
document.getElementById('next-lightbox').addEventListener('click', () => navigateLightbox(1));
