import Image from "next/image";
import { ArrowRight, ArrowUpRight, CalendarDays, CheckCircle2, MapPin, ShieldCheck, Users, Wallet } from "lucide-react";
import { SiteHeader } from "@/components/site-header";

const groupTrips = [
  {
    name: "Coorg escape",
    location: "Karnataka, India",
    duration: "2 days · 1 night",
    tag: "Weekend getaway",
    image: "https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=1100&q=85",
    note: "Sample destination — departure dates and pricing coming soon"
  },
  {
    name: "Hampi trails",
    location: "Karnataka, India",
    duration: "3 days · 2 nights",
    tag: "Culture & adventure",
    image: "https://images.unsplash.com/photo-1606293926075-69a00db7f3bb?auto=format&fit=crop&w=1100&q=85",
    note: "Sample destination — departure dates and pricing coming soon"
  },
  {
    name: "Mountain break",
    location: "Himachal Pradesh, India",
    duration: "5 days · 4 nights",
    tag: "Long escape",
    image: "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=1100&q=85",
    note: "Sample destination — departure dates and pricing coming soon"
  }
];

const thailandPlaces = [
  { name: "Phuket & Phi Phi", detail: "Island time, clear water and boat experiences", image: "https://images.unsplash.com/photo-1530789253388-582c481c54b0?auto=format&fit=crop&w=1000&q=85" },
  { name: "Bangkok & Pattaya", detail: "City energy, beaches and local experiences", image: "https://images.unsplash.com/photo-1508009603885-50cf7c579365?auto=format&fit=crop&w=1000&q=85" }
];

function SectionHeading({ eyebrow, title, copy }: { eyebrow: string; title: string; copy: string }) {
  return (
    <div className="section-heading">
      <p className="eyebrow">{eyebrow}</p>
      <div className="heading-row"><h2>{title}</h2><p>{copy}</p></div>
    </div>
  );
}

export default function HomePage() {
  return (
    <main id="top">
      <SiteHeader />
      <section className="hero">
        <div className="hero-image" />
        <div className="hero-shade" />
        <div className="hero-content page-width">
          <div className="hero-pill"><span className="live-dot" /> SMALL GROUPS. BIG MEMORIES.</div>
          <h1>Go together.<br /><em>See more.</em></h1>
          <p className="hero-copy">Good people, thoughtful trips and holidays worth talking about. Find your next group adventure or plan a Thailand escape.</p>
          <div className="hero-actions">
            <a className="button button-lime" href="#group-trips">Explore group trips <ArrowUpRight size={18} /></a>
            <a className="button button-glass" href="#thailand">Discover Thailand</a>
          </div>
          <div className="hero-proof"><span><Users size={16} /> Meet your kind of people</span><span><ShieldCheck size={16} /> Clear trip information</span></div>
        </div>
        <div className="hero-stamp"><span>TRAVEL<br />MORE<br /><b>TOGETHER</b></span><ArrowUpRight size={19} /></div>
        <div className="hero-bottom page-width"><span>MADE FOR THE CURIOUS</span><span>INDIA · THAILAND · BEYOND</span></div>
      </section>

      <section className="intro page-width" id="about">
        <div className="intro-label"><span className="tiny-star">✳</span> YOUR NEXT STORY STARTS HERE</div>
        <p>Not just another holiday. <strong>A chance to get out there, meet new people and make the most of every day away.</strong> Join one of our group trips or let us help plan your Thailand getaway.</p>
      </section>

      <section className="section page-width" id="group-trips">
        <SectionHeading eyebrow="01 / TRAVEL TOGETHER" title="Find your next\ngroup adventure." copy="From quick weekend resets to longer escapes, find a trip that fits your calendar and your kind of adventure." />
        <div className="trip-grid">
          {groupTrips.map((trip, index) => (
            <article className={`trip-card trip-card-${index + 1}`} key={trip.name}>
              <div className="trip-photo" style={{ backgroundImage: `url('${trip.image}')` }}>
                <span className="photo-tag">{trip.tag}</span><span className="photo-number">0{index + 1}</span>
              </div>
              <div className="trip-info">
                <div className="trip-location"><MapPin size={14} /> {trip.location}</div>
                <h3>{trip.name}</h3>
                <div className="trip-meta"><span><CalendarDays size={15} /> {trip.duration}</span><span className="coming-soon">Dates coming soon</span></div>
                <p className="sample-note">{trip.note}</p>
                <a className="text-link" href="#contact">Register your interest <ArrowRight size={16} /></a>
              </div>
            </article>
          ))}
        </div>
        <div className="section-footnote"><span>✳</span> We publish a trip only when its itinerary, inclusions, price and departure details are confirmed.</div>
      </section>

      <section className="thailand-section" id="thailand">
        <div className="page-width thailand-inner">
          <div className="thailand-copy">
            <p className="eyebrow eyebrow-light">02 / INTERNATIONAL GETAWAYS</p>
            <h2>Thailand is<br />calling.</h2>
            <p>Island days, lively cities and easy-going escapes. Tell us when you want to go and who is travelling — we'll help you find a package that fits.</p>
            <a className="button button-lime" href="#contact">Get a Thailand quote <ArrowUpRight size={18} /></a>
            <div className="thailand-assurance"><CheckCircle2 size={17} /> Quotations confirmed with our travel partner before booking.</div>
          </div>
          <div className="thailand-collage">
            {thailandPlaces.map((place, index) => (
              <article className={`thai-card thai-card-${index + 1}`} key={place.name}>
                <div className="thai-photo" style={{ backgroundImage: `url('${place.image}')` }} />
                <div className="thai-card-copy"><h3>{place.name}</h3><p>{place.detail}</p></div>
              </article>
            ))}
            <div className="thai-sun">THAI<br />LAND</div>
          </div>
        </div>
      </section>

      <section className="section page-width" id="how-it-works">
        <SectionHeading eyebrow="03 / SIMPLE BY DESIGN" title="From curious to\nconfirmed." copy="A straightforward booking journey, with a real person to help when you need one." />
        <div className="steps-grid">
          <div className="step"><span>01</span><div className="step-icon"><MapPin /></div><h3>Find your trip</h3><p>Explore a group departure or tell us about your Thailand plans.</p></div>
          <div className="step"><span>02</span><div className="step-icon"><Wallet /></div><h3>Know the details</h3><p>Review the itinerary, inclusions, final price and payment schedule.</p></div>
          <div className="step"><span>03</span><div className="step-icon"><CheckCircle2 /></div><h3>Secure your place</h3><p>Pay the agreed advance and receive confirmation once verified.</p></div>
        </div>
      </section>

      <section className="contact-band" id="contact">
        <div className="page-width contact-inner">
          <div><p className="eyebrow eyebrow-light">LET'S PLAN SOMETHING GOOD</p><h2>Your next trip<br /><em>starts with a hello.</em></h2><p>Share your dates, destination and group size. Our team will get back to you.</p></div>
          <a className="button button-dark" href="mailto:hello@example.com?subject=Travel%20enquiry">Send an enquiry <ArrowUpRight size={18} /></a>
        </div>
      </section>

      <footer className="footer page-width">
        <a className="brand footer-brand" href="#top" aria-label="Drifters home"><Image src="/drifters-logo.png" alt="Drifters travel logo" width={120} height={80} className="footer-logo" /></a>
        <p>Group adventures and Thailand getaways, thoughtfully planned.</p>
        <div className="footer-bottom"><span>© {new Date().getFullYear()} Drifters. All rights reserved.</span><span>Terms · Privacy · Cancellation policy</span></div>
      </footer>
    </main>
  );
}
