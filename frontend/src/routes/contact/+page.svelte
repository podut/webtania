<script>
  let nume = '';
  let telefon = '';
  let email = '';
  let mesaj = '';
  let trimis = false;
  let loading = false;

  async function handleSubmit() {
    loading = true;
    try {
      const res = await fetch('/api/contact', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ nume, telefon, email, mesaj })
      });
      if (res.ok) {
        trimis = true;
      } else {
        alert('Eroare la trimiterea mesajului.');
      }
    } catch (e) {
      alert('Eroare de rețea.');
    } finally {
      loading = false;
    }
  }
</script>

<section>
  <h2>Contactează-ne</h2>
  <div class="contact-container">
    <div class="contact-info">
      <h3>Informații de contact</h3>
      <p class="text-antet" style="margin-bottom: 32px;">
        Suntem aici să te ajutăm să găsești scaunul perfect. Vizitează-ne în showroom sau trimite-ne un mesaj.
      </p>
      
      <ul class="contact-detalii">
        <li>
          <svg xmlns="http://www.w3.org/2000/svg" class="contact-pictograma" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
          </svg>
          <span>Strada Victoriei 12, Baia Mare, România</span>
        </li>
        <li>
          <svg xmlns="http://www.w3.org/2000/svg" class="contact-pictograma" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
          </svg>
          <span>+40 744 123 456</span>
        </li>
        <li>
          <svg xmlns="http://www.w3.org/2000/svg" class="contact-pictograma" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
          </svg>
          <span>contact@webtania.ro</span>
        </li>
      </ul>

      <div class="program">
        <p><strong>Program Showroom:</strong></p>
        <p>Luni - Vineri: 09:00 - 18:00</p>
        <p>Sâmbătă: 10:00 - 14:00</p>
      </div>
    </div>

    <div class="formular-contact">
      {#if trimis}
        <div class="succes-container">
          <svg xmlns="http://www.w3.org/2000/svg" class="succes-pictograma" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <p class="succes-mesaj">
            Mesajul a fost trimis cu succes! Te vom contacta în cel mai scurt timp.
          </p>
          <button class="buton buton--mic" onclick={() => trimis = false}>Trimite alt mesaj</button>
        </div>
      {:else}
        <form onsubmit={handleSubmit}>
          <div class="form-grup">
            <label for="nume">Nume complet</label>
            <input type="text" id="nume" bind:value={nume} placeholder="Ion Popescu" required />
          </div>
          <div class="form-grup">
            <label for="telefon"> Nr. de telefon</label>
            <input type="tel" id="telefon" bind:value={telefon} placeholder="0744 123 456" required />
          </div>                
          <div class="form-grup">
            <label for="email">Adresă de email</label>
            <input type="email" id="email" bind:value={email} placeholder="ion.popescu@exemplu.ro" required />
          </div>
          <div class="form-grup">
            <label for="mesaj">Mesajul tău</label>
            <textarea id="mesaj" bind:value={mesaj} rows="5" placeholder="Cum te putem ajuta?" required></textarea>
          </div>
          <button type="submit" class="buton buton--mare btn-trimite" disabled={loading}>
            {loading ? 'Se trimite...' : 'Trimite Mesajul'}
          </button>
        </form>
      {/if}
    </div>
  </div>
</section>
