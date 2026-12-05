import React, { useEffect, useState } from "react";
import Header from "../components/Header";
import Footer from "../components/Footer";
import PageHero from "../components/PageHero";
import { getImageUrl } from "../lib/apiClient";
import { galleryService, normalizeImageField } from "../services/galleryService";
import { ImageWithFallback } from "../components/common/ImageWithFallback";
import { LoadingSpinner } from "../components/common/LoadingSpinner";

const Gallery = () => {
    const BATCH_SIZE = 24;
    const [galleryItems, setGalleryItems] = useState([]);
    const [visibleCount, setVisibleCount] = useState(BATCH_SIZE);
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        document.body.className = "portfolio-page";

        galleryService.getPortfolioItems()
            .then((activeItems) => {
                setGalleryItems(activeItems);
            })
            .catch((err) => {
                console.error("Failed to fetch gallery:", err);
            })
            .finally(() => setLoading(false));

        return () => {
            document.body.className = "";
        };
    }, []);

    // Initialize GLightbox after items are rendered
    useEffect(() => {
        if (!loading && window.GLightbox) {
            const lightbox = window.GLightbox({
                selector: ".glightbox",
                touchNavigation: true,
                loop: true,
                zoomable: true,
            });
            return () => lightbox.destroy();
        }
    }, [loading, galleryItems]);

    return (
        <>
            <Header />

            <main className="main">
                <PageHero
                title="Our Gallery"
                subtitle="Capturing life’s most precious moments through cinematic storytelling"
                backgroundImage="/assets/img/HomePage/84.webp"
                breadcrumbs={[
                    { label: 'Home', to: '/' },
                    { label: 'Gallery' }
                ]}
            />

                {/* Gallery Section */}
                <section className="section py-5">
                    <div className="container">
                        <div className="section-title text-center portfolioHeader" data-aos="fade-up">
                            <h2>A Visual Journey</h2>
                            <p className="text-muted mt-2">
                                Explore our curated collection of moments, captured with passion and precision.
                            </p>
                        </div>

                        {loading ? (
                            <div className="text-center py-5">
                                <div className="spinner-border text-gold-500" role="status">
                                    <span className="visually-hidden">Loading...</span>
                                </div>
                            </div>
                        ) : (
                            <>
                                <div className="row g-4 justify-content-center">
                                    {galleryItems.length > 0 ? (
                                        (() => {
                                            const allImages = galleryItems.flatMap((item) => {
                                                const images = normalizeImageField(item.image);
                                                return images.map((img, imgIdx) => ({
                                                    id: `${item._id || item.id || 'item'}-${imgIdx}`,
                                                    img,
                                                    title: item.title,
                                                    category: item.category
                                                }));
                                            });
                                            const visibleImages = allImages.slice(0, visibleCount);

                                            return visibleImages.map((entry) => (
                                                <div key={entry.id} className="col-lg-4 col-md-6" data-aos="fade-up" data-aos-delay="100">
                                                    <div className="gallery-item position-relative overflow-hidden rounded-3 shadow-sm h-100">
                                                        <a
                                                            href={getImageUrl(entry.img)}
                                                            className="glightbox"
                                                            data-gallery="gallery"
                                                            data-title={entry.title}
                                                            data-description={entry.category}
                                                        >
                                                            <ImageWithFallback
                                                                src={entry.img}
                                                                alt={entry.title}
                                                                className="img-fluid w-100 h-100 object-fit-cover"
                                                                style={{ minHeight: "250px", maxHeight: "300px", objectFit: "cover" }}
                                                            />
                                                            <div className="gallery-overlay position-absolute top-0 start-0 w-100 h-100 d-flex align-items-center justify-content-center bg-black bg-opacity-50 opacity-0 hover:opacity-100 transition-opacity duration-300">
                                                                <div className="text-center text-white p-3">
                                                                    <h5 className="mb-1">{entry.title}</h5>
                                                                    <p className="small mb-0 text-white-50">{entry.category}</p>
                                                                </div>
                                                            </div>
                                                        </a>
                                                    </div>
                                                </div>
                                            ));
                                        })()
                                    ) : (
                                        <div className="col-12 text-center">
                                            <p>No gallery items found.</p>
                                        </div>
                                    )}
                                </div>

                                {(() => {
                                    const totalImages = galleryItems.flatMap((item) => normalizeImageField(item.image)).length;
                                    if (totalImages > visibleCount) {
                                        return (
                                            <div className="text-center mt-5">
                                                <button
                                                    type="button"
                                                    className="btn btn-outline-warning px-4 py-2"
                                                    onClick={() => setVisibleCount((prev) => prev + BATCH_SIZE)}
                                                >
                                                    Load More Moments ({totalImages - visibleCount} remaining)
                                                </button>
                                            </div>
                                        );
                                    }
                                    return null;
                                })()}
                            </>
                        )}
                    </div>
                </section>
            </main>

            <Footer />

            <style jsx>{`
        .gallery-item:hover .gallery-overlay {
          opacity: 1 !important;
        }
        .gallery-item img {
          transition: transform 0.5s ease;
        }
        .gallery-item:hover img {
          transform: scale(1.05);
        }
      `}</style>
        </>
    );
};

export default Gallery;
