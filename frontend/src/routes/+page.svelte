<script>
  import { onMount } from 'svelte';

  let featuredProducts = [];

  onMount(async () => {
    try {
      const res = await fetch('/api/products');
      const all = await res.json();
      featuredProducts = all.slice(0, 3);
    } catch (e) {
      console.error("Error loading products:", e);
    }
  });
</script>

<header class="sectiune-hero">
  <div class="caseta-text-antet">
    <h1>Proiectăm și construim scaune mai bune, pentru o viață mai bună</h1>
    <p class="text-antet">
      Într-un mic magazin din inima orașului Baia Mare, ne petrecem zilele
      perfecționând neîncetat scaunul. Rezultatul este un amestec perfect de
      frumusețe și confort, care va avea un impact de durată asupra sănătății dumneavoastră.
    </p>
    <a class="buton buton--mare" href="/products">Cumpără scaune</a>
  </div>
  <img src="/hero.jpg" alt="Fotografie scaun" />
</header>

<section>
  <h2>Ce face scaunele noastre speciale</h2>
  <div class="grila-3-coloane">
    <div>
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="pictograma-caracteristici"
        fill="none"
        viewBox="0 0 24 24"
        stroke="currentColor"
      >
        <path
          stroke-linecap="round"
          stroke-linejoin="round"
          stroke-width="2"
          d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z"
        />
      </svg>
      <p class="titlu-caracteristici"><strong>Știința întâlnește designul</strong></p>
      <p class="text-caracteristici">
        Folosim principii de ergonomie avansată pentru a crea scaune care susțin postura corectă a corpului tău pe tot parcursul zilei.
      </p>
    </div>

    <div>
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="pictograma-caracteristici"
        fill="none"
        viewBox="0 0 24 24"
        stroke="currentColor"
      >
        <path
          stroke-linecap="round"
          stroke-linejoin="round"
          stroke-width="2"
          d="M14.828 14.828a4 4 0 01-5.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"
        />
      </svg>
      <p class="titlu-caracteristici">
        <strong>Confort maxim</strong>
      </p>
      <p class="text-caracteristici">
        Materialele premium și designul inovator garantează o experiență de relaxare de neegalat, indiferent de durata utilizării.
      </p>
    </div>

    <div>
      <svg
        xmlns="http://www.w3.org/2000/svg"
        class="pictograma-caracteristici"
        fill="none"
        viewBox="0 0 24 24"
        stroke="currentColor"
      >
        <path
          stroke-linecap="round"
          stroke-linejoin="round"
          stroke-width="2"
          d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"
        />
      </svg>
      <p class="titlu-caracteristici">
        <strong>Etic și sustenabil</strong>
      </p>
      <p class="text-caracteristici">
        Suntem dedicați protejării mediului, folosind doar materiale ecologice și procese de producție responsabile în atelierul nostru.
      </p>
    </div>
  </div>
</section>

<section class="sectiune-marturii">
  <div class="grila-3-coloane">
    <img src="/customers.jpg" alt="Oameni stând pe scaune" />
    <div class="caseta-marturii">
      <h2>"Nu am mai putea trăi fără aceste scaune"</h2>
      <blockquote class="text-marturii">
        Scaunele de la Webtania ne-au schimbat complet modul în care lucrăm și ne relaxăm acasă. Calitatea este incredibilă și designul se potrivește perfect în livingul nostru.
      </blockquote>
      <p class="autor-marturii">&mdash; Mary și Sarah Johnson</p>
    </div>
  </div>
</section>

<section>
  <h2>Cele mai vândute scaune</h2>
  <div class="grila-3-coloane" style="margin-bottom: 48px;">
    {#each featuredProducts as p}
      <figure class="scaun">
        <a href="/product/{p.id}"><img src="/{p.image}" alt="{p.alt}" /></a>
        <div class="caseta-scaun">
          <h3>{p.name}</h3>
          <p class="scaun-descriere">{p.description}</p>
          <div class="pret-scaun">
            <strong>{p.price.toFixed(2)} lei</strong>
            <a href="/product/{p.id}" class="buton buton--mic">Vezi detalii</a>
          </div>
        </div>
      </figure>
    {/each}
  </div>
  <div style="text-align: center;">
    <a href="/products" class="buton buton--mare">Vezi toate produsele &rarr;</a>
  </div>
</section>
