import { NextUIProvider } from '@nextui-org/react'
import { Route, Routes, useNavigate } from 'react-router-dom'
import { QueryClient, QueryClientProvider } from '@tanstack/react-query'
import { Navbar } from '../components/Navbar';
import AboutPage from './about/page';
import HomePage from './home/page';

function App() {
  const queryClient = new QueryClient();
  const navigator = useNavigate();

  return (
    <div className='min-h-screen'>
    <NextUIProvider navigate={navigator}>
      <QueryClientProvider client={queryClient}>
        <Navbar/>
        <Routes>
          <Route path="/" element={<HomePage/>}/>
          {/* <Route path="/blog" element={<BlogPage/>}/>
          <Route path="/blog/post/:blogIdStr" element={<BlogPostPage/>}/> */}
          <Route path="/about" element={<AboutPage/>}/>
        </Routes>
      </QueryClientProvider>
    </NextUIProvider>
    </div>
  );
}

export default App
