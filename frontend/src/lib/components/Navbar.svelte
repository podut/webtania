<script lang="ts">
  import { page } from '$app/state';
</script>

<header class="antet-pagina">
  <a href="/" class="link-logo">Magazin de Scaune Baia Mare</a>
  <nav>
    <a href="/" class="nav-link" class:activ={page.url.pathname === '/'}>Acasă</a>
    <a href="/products" class="nav-link" class:activ={page.url.pathname.startsWith('/products')}>Produse</a>
    <a href="/contact" class="nav-link" class:activ={page.url.pathname === '/contact'}>Contact</a>
    <a href="/admin" class="nav-link nav-link-admin" class:activ={page.url.pathname.startsWith('/admin')}>Admin</a>
  </nav>
</header>
