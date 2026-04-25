import React, { Suspense, lazy, useEffect } from 'react';
import { Routes, Route } from 'react-router-dom';
import Header from './components/Header';
import useCartStore from './store/useCartStore';

const Home = lazy(() => import('./pages/Home'));
const ProductDetail = lazy(() => import('./pages/ProductDetail'));
const Checkout = lazy(() => import('./pages/Checkout'));
const OtpVerification = lazy(() => import('./pages/OtpVerification'));
const OrderTracking = lazy(() => import('./pages/OrderTracking'));

const App = () => {
  const initTheme = useCartStore((state) => state.initTheme);
  
  useEffect(() => {
    initTheme();
  }, [initTheme]);

  return (
    <>
      <Header />
      <main className="main-content">
        <Suspense fallback={<div className="loading-spinner">Loading...</div>}>
          <Routes>
            <Route path="/" element={<Home />} />
            <Route path="/product/:id" element={<ProductDetail />} />
            <Route path="/checkout" element={<Checkout />} />
            <Route path="/verify-otp" element={<OtpVerification />} />
            <Route path="/track/:orderId" element={<OrderTracking />} />
          </Routes>
        </Suspense>
      </main>
    </>
  );
};

export default App;
