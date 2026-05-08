<script>
  import { onMount } from 'svelte';

  let products = [];
  let filteredProducts = [];
  let activeFilter = 'toate';
  let loading = true;

  const filters = [
    { id: 'toate', label: 'Toate' },
    { id: 'Timp liber', label: 'Timp liber' },
    { id: 'Muncă', label: 'Muncă' },
    { id: 'Bucătărie', label: 'Bucătărie' }
  ];

  onMount(async () => {
    try {
      const res = await fetch('/api/products');
      products = await res.json();
      applyFilter('toate');
    } catch (e) {
      console.error("Error loading products:", e);
    } finally {
      loading = false;
    }
  });

  function applyFilter(filterId) {
    activeFilter = filterId;
    if (filterId === 'toate') {
      filteredProducts = products;
    } else {
      filteredProducts = products.filter(p => p.category === filterId);
    }
  }
</script>

<section>
  <h2>Produsele noastre</h2>

  <div class="filtre">
    {#each filters as filter}
      <button 
        class="btn-filtru" 
        class:activ={activeFilter === filter.id}
        onclick={() => applyFilter(filter.id)}
      >
        {filter.label}
      </button>
    {/each}
  </div>

  <div class="grila-produse">
    {#if loading}
      <p class="stare-incarcare">Se încarcă produsele...</p>
    {:else if filteredProducts.length === 0}
      <p class="stare-incarcare">Niciun produs găsit în această categorie.</p>
    {:else}
      {#each filteredProducts as p}
        <a href="/product/{p.id}" class="produs-link">
          <div class="card-produs">
            <img src="/{p.image}" alt="{p.alt}" loading="lazy" />
            <div class="card-produs-continut">
              <span class="card-produs-eticheta">{p.category}</span>
              <p class="card-produs-titlu">{p.name}</p>
              <p class="card-produs-descriere">{p.description}</p>
              <p class="card-produs-pret">{p.price.toFixed(2)} lei</p>
            </div>
          </div>
        </a>
      {/each}
    {/if}
  </div>
</section>
