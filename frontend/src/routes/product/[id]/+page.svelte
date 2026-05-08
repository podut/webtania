<script>
  import { onMount } from 'svelte';
  import { page } from '$app/state';

  let product = null;
  let loading = true;
  let error = null;

  onMount(async () => {
    const id = page.params.id;
    try {
      const res = await fetch(`/api/products/${id}`);
      if (res.status === 404) {
        error = "Produsul nu a fost găsit.";
        return;
      }
      product = await res.json();
    } catch (e) {
      error = "Eroare la încărcarea produsului.";
    } finally {
      loading = false;
    }
  });
</script>

<svelte:head>
  <title>Magazin de Scaune — {product ? product.name : 'Produs'}</title>
</svelte:head>

<a href="/products" class="detaliu-inapoi">&larr; Înapoi la produse</a>

{#if loading}
  <p class="stare-incarcare">Se încarcă produsul...</p>
{:else if error}
  <p class="stare-incarcare">{error}</p>
{:else}
  <div class="detaliu-grid">
    <div class="detaliu-img-container">
      <img src="/{product.image}" alt="{product.alt}" />
    </div>
    <div class="detaliu-info">
      <div>
        <span class="detaliu-eticheta">{product.category}</span>
        {#if product.isFeatured}
          <span class="detaliu-featured">⭐ Featured</span>
        {/if}
      </div>
      <h1 class="detaliu-titlu">{product.name}</h1>
      <p class="detaliu-descriere">{product.description}</p>
      <p class="detaliu-pret">{product.price.toFixed(2)} lei</p>
      <button class="detaliu-btn">Adaugă în coș &rarr;</button>
    </div>
  </div>
{/if}
