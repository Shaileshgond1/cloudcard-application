
import React, { useEffect, useMemo, useState } from 'react';

import {
  ShoppingBag,
  Search,
  Plus,
  Trash2,
  PackageCheck,
  ShieldCheck,
  Truck,
  LogOut,
  User
} from 'lucide-react';

const API = '/api';

const money = n =>
    new Intl.NumberFormat('en-IN', {
        style: 'currency',
        currency: 'INR'
    }).format(Number(n || 0));

export default function App() {

  // Authentication states
  const [currentUser, setCurrentUser] = useState(null);

  const [authMode, setAuthMode] = useState('login');

  const [authForm, setAuthForm] = useState({
    name: '',
    email: '',
    password: ''
  });

  const [authLoading, setAuthLoading] = useState(false);

  // Application states
  const [products, setProducts] = useState([]);
  const [cart, setCart] = useState({});
  const [query, setQuery] = useState('');
  const [notice, setNotice] = useState('');
  const [busy, setBusy] = useState(false);
  const [orders, setOrders] = useState([]);
  const [tab, setTab] = useState('shop');

  // Common API request function
  async function request(path, options = {}) {

    const response = await fetch(`${API}${path}`, {
      headers: {
        'Content-Type': 'application/json'
      },
      ...options
    });

    const data = await response.json().catch(() => ({}));

    if (!response.ok) {
      throw new Error(
          data.detail ||
          data.message ||
          data.error ||
          `Request failed (${response.status})`
      );
    }

    return data;
  }

  // Load products
  async function loadProducts() {
    try {
      const data = await request('/products');
      setProducts(data);
    } catch (error) {
      setNotice(`Unable to load products: ${error.message}`);
    }
  }

  // Load logged-in user's cart and orders
  async function loadUserData(userId) {

    try {
      const [cartData, orderData] = await Promise.all([
        request(`/cart/${userId}`),
        request(`/orders/${userId}`)
      ]);

      setCart(cartData.items || {});
      setOrders(Array.isArray(orderData) ? orderData : []);

    } catch (error) {
      setNotice(`Unable to load account data: ${error.message}`);
    }
  }

  // Load products when application starts
  useEffect(() => {
    loadProducts();
  }, []);

  // Load cart and orders whenever user logs in
  useEffect(() => {

    if (currentUser) {
      loadUserData(currentUser.id);
    } else {
      setCart({});
      setOrders([]);
    }

  }, [currentUser]);

  // Login and Registration handler
  async function handleAuthentication(event) {

    event.preventDefault();

    setAuthLoading(true);
    setNotice('');

    try {

      const endpoint =
          authMode === 'login'
              ? '/users/login'
              : '/users/register';

      const body =
          authMode === 'login'
              ? {
                email: authForm.email,
                password: authForm.password
              }
              : {
                name: authForm.name,
                email: authForm.email,
                password: authForm.password
              };

      const response = await request(endpoint, {
        method: 'POST',
        body: JSON.stringify(body)
      });

      setCurrentUser(response.user);

      setAuthForm({
        name: '',
        email: '',
        password: ''
      });

      setTab('shop');

      setNotice(
          authMode === 'login'
              ? 'Welcome back! Login successful.'
              : 'Account created successfully!'
      );

    } catch (error) {

      setNotice(error.message);

    } finally {

      setAuthLoading(false);

    }
  }

  // Logout
  function handleLogout() {

    setCurrentUser(null);

    setCart({});
    setOrders([]);

    setTab('shop');

    setNotice('You have logged out successfully.');

  }

  // Authentication form input handler
  function handleAuthInput(event) {

    const { name, value } = event.target;

    setAuthForm(previous => ({
      ...previous,
      [name]: value
    }));

  }

  // Product search
  const visible = useMemo(() => {

    return products.filter(product =>
        `${product.name} ${product.description} ${product.category}`
            .toLowerCase()
            .includes(query.toLowerCase())
    );

  }, [products, query]);

  // Cart calculations
  const count = Object.values(cart).reduce(
      (total, quantity) => total + Number(quantity),
      0
  );

  const cartRows = Object.entries(cart)
      .map(([id, quantity]) => ({
        product: products.find(product => product.id === id),
        id,
        qty: quantity
      }))
      .filter(item => item.product);

  const total = cartRows.reduce(
      (sum, item) =>
          sum + Number(item.product.price) * item.qty,
      0
  );

  // Add product to cart
  async function add(product) {

    try {

      const response = await request(
          `/cart/${currentUser.id}/items`,
          {
            method: 'POST',
            body: JSON.stringify({
              productId: product.id,
              quantity: 1
            })
          }
      );

      setCart(response.items || {});

      setNotice(`${product.name} added to cart`);

    } catch (error) {

      setNotice(error.message);

    }
  }

  // Remove product from cart
  async function remove(productId) {

    try {

      const response = await request(
          `/cart/${currentUser.id}/items/${productId}`,
          {
            method: 'DELETE'
          }
      );

      setCart(response.items || {});

    } catch (error) {

      setNotice(error.message);

    }
  }

  // Checkout
  async function checkout() {

    if (!cartRows.length || !currentUser) return;

    setBusy(true);

    try {

      // Order Service handles inventory and payment
      await request('/orders', {
        method: 'POST',
        body: JSON.stringify({
          userId: currentUser.id,
          outcome: 'success'
        })
      });

      // Clear cart after successful order
      await Promise.all(
          cartRows.map(item =>
              request(
                  `/cart/${currentUser.id}/items/${item.id}`,
                  {
                    method: 'DELETE'
                  }
              )
          )
      );

      // Refresh cart and orders
      await loadUserData(currentUser.id);

      setTab('orders');

      setNotice('Order placed successfully!');

    } catch (error) {

      setNotice(`Checkout failed: ${error.message}`);

    } finally {

      setBusy(false);

    }
  }

  // Login / Registration screen
  if (!currentUser) {

    return (

        <div className="app">

          <header className="topbar">

            <a className="brand" href="#">
            <span className="brandIcon">
              <ShoppingBag size={21} />
            </span>
              cloud<span>cart</span>
            </a>

          </header>

          <main>

            {notice && (
                <div className="notice">
                  {notice}
                  <button onClick={() => setNotice('')}>×</button>
                </div>
            )}

            <section
                className="panel"
                style={{
                  maxWidth: '460px',
                  margin: '65px auto',
                  padding: '38px'
                }}
            >

              <div style={{ textAlign: 'center' }}>

                <div
                    className="brandIcon"
                    style={{
                      margin: '0 auto 18px',
                      width: '48px',
                      height: '48px'
                    }}
                >
                  <ShoppingBag size={25} />
                </div>

                <p className="eyebrow">
                  WELCOME TO CLOUDCART
                </p>

                <h2>
                  {authMode === 'login'
                      ? 'Welcome back'
                      : 'Create your account'}
                </h2>

                <p style={{ color: '#89948c', fontSize: '13px' }}>
                  {authMode === 'login'
                      ? 'Login to continue shopping.'
                      : 'Register to start shopping with us.'}
                </p>

              </div>

              <form
                  onSubmit={handleAuthentication}
                  style={{
                    marginTop: '30px',
                    display: 'flex',
                    flexDirection: 'column',
                    gap: '17px'
                  }}
              >

                {authMode === 'register' && (

                    <div>

                      <label
                          style={{
                            display: 'block',
                            marginBottom: '7px',
                            fontSize: '13px',
                            fontWeight: 600
                          }}
                      >
                        Full name
                      </label>

                      <input
                          type="text"
                          name="name"
                          value={authForm.name}
                          onChange={handleAuthInput}
                          placeholder="Enter your name"
                          required
                          style={inputStyle}
                      />

                    </div>

                )}

                <div>

                  <label style={labelStyle}>
                    Email address
                  </label>

                  <input
                      type="email"
                      name="email"
                      value={authForm.email}
                      onChange={handleAuthInput}
                      placeholder="Enter your email"
                      required
                      style={inputStyle}
                  />

                </div>

                <div>

                  <label style={labelStyle}>
                    Password
                  </label>

                  <input
                      type="password"
                      name="password"
                      value={authForm.password}
                      onChange={handleAuthInput}
                      placeholder="Enter your password"
                      required
                      style={inputStyle}
                  />

                </div>

                <button
                    type="submit"
                    className="primary wide"
                    disabled={authLoading}
                    style={{ marginTop: '8px' }}
                >
                  {authLoading
                      ? 'Please wait...'
                      : authMode === 'login'
                          ? 'Login'
                          : 'Create account'}
                </button>

              </form>

              <div
                  style={{
                    textAlign: 'center',
                    marginTop: '25px',
                    fontSize: '13px',
                    color: '#65736b'
                  }}
              >

                {authMode === 'login'
                    ? "Don't have an account? "
                    : 'Already have an account? '}

                <button
                    onClick={() => {
                      setAuthMode(
                          authMode === 'login' ? 'register' : 'login'
                      );
                      setAuthForm({
                        name: '',
                        email: '',
                        password: ''
                      });
                      setNotice('');
                    }}
                    style={{
                      border: 'none',
                      background: 'none',
                      color: '#203d32',
                      fontWeight: 700,
                      cursor: 'pointer',
                      font: 'inherit'
                    }}
                >
                  {authMode === 'login'
                      ? 'Register'
                      : 'Login'}
                </button>

              </div>

            </section>

          </main>

          <footer>
            <a className="brand" href="#">
            <span className="brandIcon">
              <ShoppingBag size={18} />
            </span>
              cloud<span>cart</span>
            </a>

            <small>
              Thoughtful essentials. Simple shopping.
            </small>

            <small>© 2026 CloudCart Demo</small>
          </footer>

        </div>

    );
  }

  // Main CloudCart application
  return (

      <div className="app">

        <header className="topbar">

          <a className="brand" href="#">
          <span className="brandIcon">
            <ShoppingBag size={21} />
          </span>
            cloud<span>cart</span>
          </a>

          <div className="search">

            <Search size={18} />

            <input
                value={query}
                onChange={event => setQuery(event.target.value)}
                placeholder="Search everyday essentials..."
            />

          </div>

          <nav>

            <button
                className={tab === 'shop' ? 'active' : ''}
                onClick={() => setTab('shop')}
            >
              Shop
            </button>

            <button
                className={tab === 'orders' ? 'active' : ''}
                onClick={() => setTab('orders')}
            >
              Orders
            </button>

            <button
                className="cartBtn"
                onClick={() => setTab('cart')}
            >
              <ShoppingBag size={18} />
              Cart <b>{count}</b>
            </button>

            <button
                onClick={handleLogout}
                title="Logout"
                style={{
                  display: 'flex',
                  alignItems: 'center',
                  gap: '5px'
                }}
            >
              <LogOut size={17} />
              Logout
            </button>

          </nav>

        </header>

        <main>

          {notice && (

              <div className="notice">
                {notice}

                <button onClick={() => setNotice('')}>
                  ×
                </button>
              </div>

          )}

          <div
              style={{
                display: 'flex',
                justifyContent: 'flex-end',
                alignItems: 'center',
                gap: '7px',
                marginTop: '15px',
                color: '#65736b',
                fontSize: '12px'
              }}
          >
            <User size={15} />
            {currentUser.name}
          </div>

          {tab === 'shop' && (

              <>

                <section className="hero">

                  <div>

                    <p className="eyebrow">
                      THE EVERYDAY EDIT
                    </p>

                    <h1>
                      Good finds.
                      <br />
                      <em>Better living.</em>
                    </h1>

                    <p className="heroText">
                      Thoughtful essentials for the way you live,
                      work and move.
                    </p>

                    <button
                        className="primary"
                        onClick={() =>
                            document
                                .getElementById('catalog')
                                .scrollIntoView({ behavior: 'smooth' })
                        }
                    >
                      Explore collection <span>→</span>
                    </button>

                  </div>

                  <div className="heroArt">

                    <div className="sun"></div>
                    <div className="bag">CC</div>
                    <div className="artTag">
                      CURATED FOR YOU
                    </div>

                  </div>

                </section>

                <section className="benefits">

                  <div>
                    <Truck />

                    <span>
                  <b>Free delivery</b>
                  <small>On orders over ₹2,000</small>
                </span>
                  </div>

                  <div>
                    <ShieldCheck />

                    <span>
                  <b>Secure checkout</b>
                  <small>Protected shopping</small>
                </span>
                  </div>

                  <div>
                    <PackageCheck />

                    <span>
                  <b>Easy returns</b>
                  <small>14-day return window</small>
                </span>
                  </div>

                </section>

                <section id="catalog" className="catalog">

                  <div className="sectionHead">

                    <div>
                      <p className="eyebrow">
                        OUR COLLECTION
                      </p>

                      <h2>Shop the essentials</h2>
                    </div>

                    <span>{visible.length} products</span>

                  </div>

                  <div className="products">

                    {visible.map((product, index) => (

                        <article className="product" key={product.id}>

                          <div className={`productArt art${index % 4}`}>

                            {product.imageUrl ? (
                                <img
                                    src={product.imageUrl}
                                    alt={product.name}
                                    onError={event => {
                                      event.currentTarget.style.display = 'none';
                                    }}
                                    style={{
                                      width: '100%',
                                      height: '100%',
                                      objectFit: 'contain',
                                      padding: '15px'
                                    }}
                                />
                            ) : (
                                <div className="productGlyph">
                                  {['◒', '◉', '▱', '◇'][index % 4]}
                                </div>
                            )}

                            <span>{product.category}</span>

                            <button
                                className="quickAdd"
                                onClick={() => add(product)}
                                aria-label={`Add ${product.name} to cart`}
                            >
                              <Plus size={18} />
                            </button>

                          </div>

                          <div className="productInfo">

                            <div>
                              <h3>{product.name}</h3>
                              <p>{product.description}</p>
                            </div>

                            <b>{money(product.price)}</b>

                          </div>

                        </article>

                    ))}

                  </div>

                  {!products.length && (

                      <p className="empty">
                        Loading products... Check your backend services.
                      </p>

                  )}

                </section>

              </>

          )}

          {tab === 'cart' && (

              <section className="panel">

                <p className="eyebrow">
                  YOUR SELECTION
                </p>

                <h2>Shopping cart</h2>

                {cartRows.length ? (

                    <>

                      <div className="cartRows">

                        {cartRows.map(item => (

                            <div className="cartRow" key={item.id}>

                              <div className="miniArt">
                                {item.product.name.slice(0, 1)}
                              </div>

                              <div className="cartName">

                                <b>{item.product.name}</b>

                                <small>
                                  {money(item.product.price)} · Qty {item.qty}
                                </small>

                              </div>

                              <button
                                  className="iconBtn"
                                  onClick={() => remove(item.id)}
                              >
                                <Trash2 size={18} />
                              </button>

                            </div>

                        ))}

                      </div>

                      <div className="summary">

                        <span>Subtotal</span>
                        <b>{money(total)}</b>

                      </div>

                      <button
                          className="primary wide"
                          disabled={busy}
                          onClick={checkout}
                      >
                        {busy
                            ? 'Processing...'
                            : 'Place order · Mock payment'}
                      </button>

                      <small className="disclaimer">
                        Demo checkout only. No real payment is collected.
                      </small>

                    </>

                ) : (

                    <p className="empty">
                      Your cart is waiting for something good.
                    </p>

                )}

              </section>

          )}

          {tab === 'orders' && (

              <section className="panel">

                <p className="eyebrow">
                  YOUR ACCOUNT
                </p>

                <h2>Recent orders</h2>

                {orders.length ? (

                    orders.slice().reverse().map(order => (

                        <div className="order" key={order.id}>

                          <div>

                            <b>
                              Order #{order.id.slice(0, 8)}
                            </b>

                            <small>
                              {new Date(order.createdAt).toLocaleString()}
                            </small>

                          </div>

                          <span className="status">
                    {order.status}
                  </span>

                        </div>

                    ))

                ) : (

                    <p className="empty">
                      No orders yet. Your next great find is one click away.
                    </p>

                )}

              </section>

          )}

        </main>

        <footer>

          <a className="brand" href="#">
          <span className="brandIcon">
            <ShoppingBag size={18} />
          </span>
            cloud<span>cart</span>
          </a>

          <small>
            Thoughtful essentials. Simple shopping.
          </small>

          <small>© 2026 CloudCart Demo</small>

        </footer>

      </div>

  );

}

// Authentication input styles
const labelStyle = {
  display: 'block',
  marginBottom: '7px',
  fontSize: '13px',
  fontWeight: 600
};

const inputStyle = {
  width: '100%',
  height: '44px',
  padding: '0 12px',
  border: '1px solid #e1e6df',
  borderRadius: '8px',
  outline: 'none',
  fontSize: '14px',
  fontFamily: 'DM Sans, sans-serif',
  background: '#fafbf9'
};
