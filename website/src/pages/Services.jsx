import React, { useEffect, useState } from 'react';
import { useSettings } from '../hooks/useSettings';
import Header from '../components/Header';
import Footer from '../components/Footer';
import PageHero from '../components/PageHero';

const defaultServicesList = [
  {
    id: 1,
    title: 'Commercial Photography',
    description: 'High-quality photography for businesses, products and marketing.',
    cta: '/service-details'
  },
  {
    id: 2,
    title: 'Wedding & Events',
    description: 'Capture memorable wedding and event moments with storytelling approach.',
    cta: '/service-details'
  },
  {
    id: 3,
    title: 'Editorial & Portraits',
    description: 'Portraits and editorial shoots tailored to your brand or personal style.',
    cta: '/service-details'
  },
  {
    id: 4,
    title: 'Product Photography',
    description: 'Clean, consistent product images ideal for e-commerce and catalogs.',
    cta: '/service-details'
  },
  {
    id: 5,
    title: 'Cinematography & Films',
    description: 'Short films and promotional videos to showcase your story.',
    cta: '/films'
  },
  {
    id: 6,
    title: 'Retouching & Post-Production',
    description: 'Professional retouching and color grading services.',
    cta: '/service-details'
  }
];

const Services = () => {
  const { settings } = useSettings();
  const businessName = settings?.businessName || "Photography";
  const [services, setServices] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    document.body.className = 'services-page';

    fetch('/api/services')
      .then(res => res.json())
      .then(data => {
        if (Array.isArray(data)) {
          const active = data.filter(s => s.status === 'Active');
          if (active.length > 0) {
            setServices(active.map((s, idx) => ({
              id: s.id || s._id || idx + 1,
              title: s.name,
              description: s.description || 'Professional photography and cinematic excellence tailored to your occasion.',
              cta: s.category === 'video' ? '/films' : '/quote',
              category: s.category || 'photography'
            })));
            return;
          }
        }
        setServices(defaultServicesList);
      })
      .catch(err => {
        console.error("Error fetching services:", err);
        setServices(defaultServicesList);
      })
      .finally(() => setLoading(false));

    return () => {
      document.body.className = '';
    };
  }, []);

  return (
    <>
      <Header />

      <PageHero
        title="Services"
        subtitle="Explore the range of photography & filmmaking services we offer."
        backgroundImage="/assets/img/HomePage/7.webp"
        breadcrumbs={[
          { label: 'Home', to: '/' },
          { label: 'Services' }
        ]}
      />

      <main className="main">
        <section id="services" className="services section light-background">
          <div className="container" data-aos="fade-up" data-aos-delay="100">
            {/* Fresh Services Header */}
            <div className="services-header">
              <h2>Why Choose Our Services</h2>
              <p>At {businessName}, we craft timeless stories filled with emotion, elegance, and authenticity</p>
            </div>

            {/* Modern Service Cards Grid */}
            <div className="row g-4 mb-5">
              {loading ? (
                <div className="col-12 text-center py-5">
                  <div className="spinner-border text-warning" role="status">
                    <span className="visually-hidden">Loading...</span>
                  </div>
                </div>
              ) : services.map((s, idx) => (
                <div key={s.id || idx} className={`col-lg-4 col-md-6 ${idx === 0 ? 'featured-service' : ''}`} data-aos="fade-up" data-aos-delay={100 + (idx % 6) * 100}>
                  <div className={`service-card-modern ${idx === 0 ? 'featured' : ''}`}>
                    <div className="service-number">{String(idx + 1).padStart(2, '0')}</div>
                    <div className="service-icon">
                      {s.category === 'drone' ? (
                        <i className="bi bi-airplane" />
                      ) : s.category === 'video' ? (
                        <i className="bi bi-film" />
                      ) : idx % 6 === 0 ? (
                        <i className="bi bi-camera" />
                      ) : idx % 6 === 1 ? (
                        <i className="bi bi-heart" />
                      ) : idx % 6 === 2 ? (
                        <i className="bi bi-person-circle" />
                      ) : idx % 6 === 3 ? (
                        <i className="bi bi-images" />
                      ) : idx % 6 === 4 ? (
                        <i className="bi bi-film" />
                      ) : (
                        <i className="bi bi-magic" />
                      )}
                    </div>
                    <h3>{s.title}</h3>
                    <p>{s.description}</p>
                    <a href={s.cta} className="service-link">
                      Explore Service
                      <i className="bi bi-arrow-right" />
                    </a>
                  </div>
                </div>
              ))}
            </div>

            {/* CTA Section */}
            <div className="row mt-5" data-aos="fade-up" data-aos-delay="400">
              <div className="col-lg-12 text-center">
                <div className="">
                  <h4>Ready to book a shoot?</h4>
                  <p>Contact our team to discuss your requirements and get a custom quote.</p>
                  <a href="/quote" className="cta-link">
                    <span>Get Free Quote</span>
                    <i className="bi bi-arrow-right" />
                  </a>
                </div>
              </div>
            </div>

          </div>
        </section>
      </main>

      <Footer />
    </>
  );
};

export default Services;
