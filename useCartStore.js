import { create } from 'zustand';
import { persist } from 'zustand/middleware';

const useCartStore = create(
  persist(
    (set, get) => ({
      items: [],
      lang: 'en',
      
      toggleLang: () => set((state) => ({ lang: state.lang === 'en' ? 'hi' : 'en' })),
      
      addToCart: (product, qty = 1) => {
        set((state) => {
          const existing = state.items.find((item) => item.id === product.id);
          if (existing) {
            return {
              items: state.items.map((item) =>
                item.id === product.id ? { ...item, qty: item.qty + qty } : item
              ),
            };
          }
          return { items: [...state.items, { ...product, qty }] };
        });
      },
      
      removeFromCart: (productId) => {
        set((state) => ({
          items: state.items.filter((item) => item.id !== productId),
        }));
      },
      
      updateQty: (productId, qty) => {
        set((state) => {
          if (qty <= 0) {
            return { items: state.items.filter((item) => item.id !== productId) };
          }
          return {
            items: state.items.map((item) =>
              item.id === productId ? { ...item, qty } : item
            ),
          };
        });
      },
      
      clearCart: () => set({ items: [] }),
      
      getCartTotal: () => {
        const { items } = get();
        return items.reduce((total, item) => total + item.price * item.qty, 0);
      },
      
      getCartCount: () => {
        const { items } = get();
        return items.reduce((count, item) => count + item.qty, 0);
      },

      initTheme: () => {
        document.documentElement.classList.add('dark');
      }
    }),
    {
      name: 'apna-kirana-cart',
    }
  )
);

export default useCartStore;
