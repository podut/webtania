<script>
  import { onMount } from 'svelte';
  import "./admin.css";

  let loggedIn = false;
  let username = '';
  let password = '';
  let loginError = '';

  let products = [];
  let loadingProducts = false;

  // New product form
  let newProduct = {
    name: '',
    category: '',
    price: 0,
    description: '',
    image: '',
    alt: '',
    isFeatured: false
  };
  let newProductImageFile = null;
  let adaugaMesaj = '';
  let adaugaStatus = '';

  // Edit product
  let editProductData = null;
  let editProductImageFile = null;
  let editMesaj = '';
  let editStatus = '';
  let showModal = false;

  onMount(() => {
    const token = localStorage.getItem("webtania_admin_token");
    if (token) {
      loggedIn = true;
      loadProducts();
    }
  });

  async function handleLogin() {
    try {
      const res = await fetch('/api/admin/login', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ username, password })
      });
      if (res.ok) {
        const { token } = await res.json();
        localStorage.setItem("webtania_admin_token", token);
        loggedIn = true;
        loadProducts();
      } else {
        const err = await res.json();
        loginError = err.detail || 'Credențiale incorecte.';
      }
    } catch (e) {
      loginError = 'Eroare de conexiune.';
    }
  }

  async function handleLogout() {
    const token = localStorage.getItem("webtania_admin_token");
    try {
      await fetch('/api/admin/logout', {
        method: 'POST',
        headers: { 'Authorization': `Bearer ${token}` }
      });
    } catch (e) {}
    localStorage.removeItem("webtania_admin_token");
    loggedIn = false;
  }

  async function loadProducts() {
    loadingProducts = true;
    try {
      const res = await fetch('/api/products');
      products = await res.json();
    } catch (e) {
      console.error(e);
    } finally {
      loadingProducts = false;
    }
  }

  async function uploadImage(file) {
    const token = localStorage.getItem("webtania_admin_token");
    const formData = new FormData();
    formData.append("fisier", file);
    const res = await fetch('/api/upload', {
      method: 'POST',
      headers: { 'Authorization': `Bearer ${token}` },
      body: formData
    });
    if (!res.ok) throw new Error("Eroare upload");
    const { filename } = await res.json();
    return filename;
  }

  async function handleAddProduct() {
    adaugaMesaj = "Se procesează...";
    adaugaStatus = "";
    const token = localStorage.getItem("webtania_admin_token");

    try {
      let filename = newProduct.image;
      if (newProductImageFile) {
        filename = await uploadImage(newProductImageFile);
      }

      const res = await fetch('/api/products', {
        method: 'POST',
        headers: { 
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${token}`
        },
        body: JSON.stringify({ ...newProduct, image: filename })
      });

      if (res.status === 201) {
        adaugaMesaj = "Produs adăugat cu succes!";
        adaugaStatus = "succes";
        newProduct = { name: '', category: '', price: 0, description: '', image: '', alt: '', isFeatured: false };
        newProductImageFile = null;
        loadProducts();
      } else {
        adaugaMesaj = "Eroare la adăugare.";
        adaugaStatus = "eroare";
      }
    } catch (e) {
      adaugaMesaj = e.message;
      adaugaStatus = "eroare";
    }
  }

  async function handleEditProduct() {
    editMesaj = "Se salvează...";
    editStatus = "";
    const token = localStorage.getItem("webtania_admin_token");

    try {
      let filename = editProductData.image;
      if (editProductImageFile) {
        filename = await uploadImage(editProductImageFile);
      }

      const res = await fetch(`/api/products/${editProductData.id}`, {
        method: 'PUT',
        headers: { 
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${token}`
        },
        body: JSON.stringify({ ...editProductData, image: filename })
      });

      if (res.ok) {
        editMesaj = "Actualizat cu succes!";
        editStatus = "succes";
        loadProducts();
        setTimeout(() => showModal = false, 1000);
      } else {
        editMesaj = "Eroare la actualizare.";
        editStatus = "eroare";
      }
    } catch (e) {
      editMesaj = e.message;
      editStatus = "eroare";
    }
  }

  async function deleteProduct(id, name) {
    if (!confirm(`Ștergi ${name}?`)) return;
    const token = localStorage.getItem("webtania_admin_token");
    try {
      const res = await fetch(`/api/products/${id}`, {
        method: 'DELETE',
        headers: { 'Authorization': `Bearer ${token}` }
      });
      if (res.status === 204) {
        loadProducts();
      }
    } catch (e) {}
  }

  function openEdit(p) {
    editProductData = { ...p };
    editProductImageFile = null;
    editMesaj = '';
    editStatus = '';
    showModal = true;
  }
</script>

{#if !loggedIn}
  <div class="ecran-login">
    <div class="login-card">
      <h1 class="login-titlu">Panou Admin</h1>
      <p class="login-subtitlu">Autentifică-te pentru a gestiona produsele</p>
      <form onsubmit={handleLogin}>
        <div class="camp">
          <label for="username">Utilizator</label>
          <input type="text" id="username" bind:value={username} required />
        </div>
        <div class="camp" style="margin-top: 16px;">
          <label for="password">Parolă</label>
          <input type="password" id="password" bind:value={password} required />
        </div>
        <button type="submit" class="btn-primar" style="margin-top: 24px; width: 100%;">Autentifică-te</button>
        {#if loginError}
          <p class="eroare-login">{loginError}</p>
        {/if}
      </form>
    </div>
  </div>
{:else}
  <div class="panou-admin">
    <header class="admin-antet">
      <span class="admin-titlu">Panou Admin</span>
      <div style="display: flex; gap: 12px;">
        <a href="/" class="btn-logout" style="text-decoration: none;">Site principal</a>
        <button class="btn-logout" onclick={handleLogout}>Deconectare</button>
      </div>
    </header>

    <main class="admin-main">
      <section class="sectiune-card">
        <h2 class="sectiune-titlu">Adaugă Produs Nou</h2>
        <form onsubmit={handleAddProduct}>
          <div class="grila-form">
            <div class="camp">
              <label for="name">Nume produs</label>
              <input type="text" id="name" bind:value={newProduct.name} required />
            </div>
            <div class="camp">
              <label for="category">Categorie</label>
              <select id="category" bind:value={newProduct.category} required>
                <option value="">Alege:</option>
                <option value="Timp liber">Timp liber</option>
                <option value="Muncă">Muncă</option>
                <option value="Bucătărie">Bucătărie</option>
              </select>
            </div>
            <div class="camp">
              <label for="price">Preț (lei)</label>
              <input type="number" id="price" bind:value={newProduct.price} step="0.01" required />
            </div>
            <div class="camp camp--larg">
              <label for="description">Descriere</label>
              <textarea id="description" bind:value={newProduct.description} rows="3" required></textarea>
            </div>
            <div class="camp camp--larg">
              <label for="image">Imagine</label>
              <input type="file" onchange={(e) => newProductImageFile = e.target.files[0]} />
            </div>
            <div class="camp camp--larg">
              <label for="alt">Text Alt</label>
              <input type="text" id="alt" bind:value={newProduct.alt} required />
            </div>
            <div class="camp camp--checkbox">
              <input type="checkbox" id="isFeatured" bind:checked={newProduct.isFeatured} />
              <label for="isFeatured">Featured</label>
            </div>
          </div>
          <button type="submit" class="btn-primar">Adaugă Produs</button>
          {#if adaugaMesaj}
            <p class="mesaj mesaj--{adaugaStatus}">{adaugaMesaj}</p>
          {/if}
        </form>
      </section>

      <section class="sectiune-card">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
          <h2 class="sectiune-titlu" style="margin: 0;">Produse Existente</h2>
          <button class="btn-primar" style="padding: 8px 16px;" onclick={loadProducts}>Reîncarcă</button>
        </div>
        <div class="tabel-container">
          <table class="tabel-produse">
            <thead>
              <tr>
                <th>ID</th>
                <th>Imagine</th>
                <th>Nume</th>
                <th>Categorie</th>
                <th>Preț</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              {#each products as p}
                <tr>
                  <td>{p.id}</td>
                  <td><img src="/{p.image}" alt={p.alt} class="tabel-img" /></td>
                  <td>{p.name}</td>
                  <td>{p.category}</td>
                  <td>{p.price.toFixed(2)} lei</td>
                  <td>
                    <button class="btn-edit" onclick={() => openEdit(p)}>Editează</button>
                    <button class="btn-sterge" onclick={() => deleteProduct(p.id, p.name)}>Șterge</button>
                  </td>
                </tr>
              {/each}
            </tbody>
          </table>
        </div>
      </section>
    </main>
  </div>
{/if}

{#if showModal && editProductData}
  <div class="modal-overlay">
    <div class="modal-card">
      <h3 class="sectiune-titlu">Editează {editProductData.name}</h3>
      <form onsubmit={handleEditProduct}>
        <div class="grila-form">
          <div class="camp">
            <label for="e-name">Nume</label>
            <input type="text" id="e-name" bind:value={editProductData.name} required />
          </div>
          <div class="camp">
            <label for="e-category">Categorie</label>
            <select id="e-category" bind:value={editProductData.category} required>
              <option value="Timp liber">Timp liber</option>
              <option value="Muncă">Muncă</option>
              <option value="Bucătărie">Bucătărie</option>
            </select>
          </div>
          <div class="camp">
            <label for="e-price">Preț</label>
            <input type="number" id="e-price" bind:value={editProductData.price} step="0.01" required />
          </div>
          <div class="camp camp--larg">
            <label for="e-description">Descriere</label>
            <textarea id="e-description" bind:value={editProductData.description} rows="3" required></textarea>
          </div>
          <div class="camp camp--larg">
            <label for="e-image">Schimbă imaginea</label>
            <input type="file" onchange={(e) => editProductImageFile = e.target.files[0]} />
          </div>
          <div class="camp camp--larg">
            <label for="e-alt">Text Alt</label>
            <input type="text" id="e-alt" bind:value={editProductData.alt} required />
          </div>
          <div class="camp camp--checkbox">
            <input type="checkbox" id="e-feat" bind:checked={editProductData.isFeatured} />
            <label for="e-feat">Featured</label>
          </div>
        </div>
        <div style="display: flex; gap: 12px; justify-content: flex-end;">
          <button type="button" class="btn-logout" style="color: #333; border-color: #ccc;" onclick={() => showModal = false}>Anulează</button>
          <button type="submit" class="btn-primar">Salvează</button>
        </div>
        {#if editMesaj}
          <p class="mesaj mesaj--{editStatus}">{editMesaj}</p>
        {/if}
      </form>
    </div>
  </div>
{/if}
