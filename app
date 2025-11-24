import React, { useState, useEffect } from 'react';
import { Beaker, Atom, Flame, BookOpen, CheckCircle, XCircle, ArrowRight, RotateCcw, Trophy, Info } from 'lucide-react';

// --- DATA ---

const generalQuizData = [
  {
    id: 1,
    question: "Který prvek VI.A skupiny je radioaktivní?",
    options: ["Síra (S)", "Polonium (Po)", "Selen (Se)", "Tellur (Te)"],
    correct: 1,
    explanation: "Polonium je radioaktivní kovový prvek objevený Marií Curie-Skłodowskou."
  },
  {
    id: 2,
    question: "Která sloučenina síry se používá k síření sudů a dezinfekci?",
    options: ["H₂S", "SO₂", "H₂SO₄", "ZnS"],
    correct: 1,
    explanation: "Oxid siřičitý (SO₂) má dezinfekční a bělící účinky, používá se k síření vinařských sudů."
  },
  {
    id: 3,
    question: "Jakou vlastnost má koncentrovaná kyselina sírová, díky které odebírá látkám vodu?",
    options: ["Je radioaktivní", "Je hygroskopická", "Je těkavá", "Zapáchá po zkažených vejcích"],
    correct: 1,
    explanation: "Koncentrovaná H₂SO₄ je silně hygroskopická (odebírá vodu), proto uhelnatí organické látky."
  },
  {
    id: 4,
    question: "Který plyn má charakteristický zápach po zkažených vejcích?",
    options: ["SO₂", "SO₃", "H₂S (sulfan)", "O₂"],
    correct: 2,
    explanation: "Sulfan (sirovodík) je vysoce toxický plyn se zápachem po zkažených vejcích."
  },
  {
    id: 5,
    question: "Které dva prvky VI.A skupiny se používají na výrobu polovodičů?",
    options: ["Síra a Kyslík", "Selen a Tellur", "Polonium a Síra", "Kyslík a Selen"],
    correct: 1,
    explanation: "Selen (Se) a Tellur (Te) jsou polokovy s využitím v polovodičové technice a fotocitlivých materiálech."
  },
  {
    id: 6,
    question: "Co je to 'Oleum'?",
    options: ["Zředěná kyselina sírová", "Roztok oxidu sírového v kyselině sírové (kyselina disírová)", "Čistá síra", "Síran měďnatý"],
    correct: 1,
    explanation: "Oleum je dýmavá kyselina sírová, chemicky směs H₂SO₄ a SO₃ (resp. H₂S₂O₇)."
  },
  {
    id: 7,
    question: "Jaké je hlavní využití čisté síry?",
    options: ["Výroba H₂SO₄ a vulkanizace kaučuku", "Palivo do raket", "Výroba skla", "Dezinfekce pitné vody"],
    correct: 0,
    explanation: "Nejvíce síry se spotřebuje na výrobu kyseliny sírové a při výrobě pryže (vulkanizace)."
  },
  {
    id: 8,
    question: "Jaké je společné využití sulfidů (např. PbS, ZnS)?",
    options: ["Jako hnojiva", "Jako rudy pro výrobu kovů", "Jako palivo", "Pro výrobu plastů"],
    correct: 1,
    explanation: "Sulfidy jako galenit (PbS) nebo sfalerit (ZnS) slouží jako významné rudy pro získávání olova a zinku."
  },
  {
    id: 9,
    question: "Která z uvedených vlastností platí pro sulfan (H₂S)?",
    options: ["Je to kapalina vonící po fialkách", "Je silně jedovatý a má redukční účinky", "Je silné oxidační činidlo", "Je to pevná žlutá látka"],
    correct: 1,
    explanation: "Sulfan je prudce jedovatý plyn a v chemických reakcích vystupuje často jako redukční činidlo."
  }
];

const nomenclatureData = [
  { formula: "H₂S", name: "Sulfan (sirovodík)" },
  { formula: "CuSO₄·5H₂O", name: "Pentahydrát síranu měďnatého (modrá skalice)" },
  { formula: "ZnS", name: "Sulfid zinečnatý (sfalerit)" },
  { formula: "SO₃", name: "Oxid sírový" },
  { formula: "H₂S₂O₇", name: "Kyselina disírová (oleum)" },
  { formula: "Al₂(SO₄)₃", name: "Síran hlinitý" },
  { formula: "SO₂", name: "Oxid siřičitý" },
  { formula: "PbS", name: "Sulfid olovnatý (galenit)" },
  { formula: "Cr₂(SO₄)₃", name: "Síran chromitý" },
  { formula: "ZnSO₄·7H₂O", name: "Heptahydrát síranu zinečnatého (bílá skalice)" },
  { formula: "H₂SO₄", name: "Kyselina sírová" },
  { formula: "FeS₂", name: "Disulfid železnatý (pyrit)" },
  { formula: "CaSO₄·2H₂O", name: "Dihydrát síranu vápenatého (sádrovec)" }
];

const reactionData = [
  {
    id: 1,
    intro: "Reakce mědi (Cu) s kyselinou sírovou.",
    question: "Jak reaguje měď se ZŘEDĚNOU H₂SO₄?",
    options: [
      "Vzniká CuSO₄ + H₂",
      "Nereaguje (ušlechtilý kov)",
      "Vzniká CuSO₄ + SO₂ + H₂O",
      "Vybuchuje"
    ],
    correct: 1,
    explanation: "Měď je ušlechtilý kov (v Beketovově řadě napravo od vodíku), proto se zředěnými kyselinami nevytěsňuje vodík."
  },
  {
    id: 2,
    intro: "Reakce mědi (Cu) s kyselinou sírovou.",
    question: "Jak reaguje měď s KONCENTROVANOU H₂SO₄?",
    options: [
      "Nereaguje",
      "Vzniká CuSO₄ + H₂",
      "Vzniká CuSO₄ + SO₂ + 2H₂O",
      "Vzniká CuO + S"
    ],
    correct: 2,
    explanation: "Koncentrovaná kyselina má silné oxidační účinky. Měď se oxiduje na CuSO₄ a redukuje se síra (vzniká SO₂)."
  },
  {
    id: 3,
    intro: "Doplňte produkty rovnice.",
    question: "Ba(OH)₂ + H₂SO₄ → ???",
    options: [
      "BaSO₄ + 2H₂O",
      "BaS + H₂O + O₂",
      "Ba(SO₄)₂ + H₂",
      "Nereaguje"
    ],
    correct: 0,
    explanation: "Jde o neutralizaci. Vzniká nerozpustná bílá sraženina síranu barnatého (BaSO₄) a voda."
  },
  {
    id: 4,
    intro: "Doplňte produkty rovnice.",
    question: "H₂O + SO₂ → ???",
    options: [
      "H₂SO₄",
      "H₂SO₃ (Kyselina siřičitá)",
      "H₂S + O₂",
      "S + H₂O₂"
    ],
    correct: 1,
    explanation: "Oxid siřičitý je kyselinotvorný oxid, s vodou tvoří slabou kyselinu siřičitou."
  },
  {
    id: 5,
    intro: "Syntéza z prvků.",
    question: "H₂ + S → ???",
    options: [
      "H₂S (sulfan)",
      "H₂SO₄",
      "H₂O + SO₂",
      "Nereaguje"
    ],
    correct: 0,
    explanation: "Přímou syntézou vodíku a síry vzniká plyn sulfan (sirovodík)."
  },
  {
    id: 6,
    intro: "Ředění olea (poslední fáze výroby).",
    question: "H₂S₂O₇ + H₂O → ???",
    options: [
      "2 H₂SO₄",
      "H₂SO₄ + SO₂",
      "H₂S + 2 O₂",
      "H₂SO₃ + H₂O₂"
    ],
    correct: 0,
    explanation: "Reakcí kyseliny disírové (olea) s vodou vznikají dvě molekuly kyseliny sírové."
  },
  {
    id: 7,
    intro: "Reakce železa (Fe) s kyselinou sírovou.",
    question: "Jak reaguje železo se ZŘEDĚNOU H₂SO₄?",
    options: [
      "Nereaguje",
      "Vzniká FeSO₄ + H₂",
      "Vzniká Fe₂(SO₄)₃ + SO₂",
      "Vzniká FeS + O₂"
    ],
    correct: 1,
    explanation: "Železo je neušlechtilý kov, proto vytěsňuje ze zředěné kyseliny vodík. Vzniká síran železnatý a vodík."
  },
  {
    id: 8,
    intro: "Reakce železa (Fe) s kyselinou sírovou.",
    question: "Jak reaguje železo s KONCENTROVANOU H₂SO₄?",
    options: [
      "Bouřlivě vzniká vodík",
      "Za studena se pasivuje (nereaguje)",
      "Vzniká FeS",
      "Okamžitě se rozpustí na Fe²⁺"
    ],
    correct: 1,
    explanation: "Koncentrovaná H₂SO₄ železo za studena pasivuje (vytvoří na povrchu ochrannou vrstvičku oxidů). K reakci dochází až za horka."
  },
  {
    id: 9,
    intro: "Spalování sulfanu.",
    question: "H₂S + O₂ → ??? (úplná oxidace)",
    options: [
      "H₂SO₄",
      "SO₂ + H₂O",
      "S + H₂O",
      "H₂ + SO₃"
    ],
    correct: 1,
    explanation: "Hořením sulfanu vzniká oxid siřičitý a voda."
  },
  {
    id: 10,
    intro: "Vznik kyseliny sírové (nebo olea).",
    question: "SO₃ + H₂SO₄ → ???",
    options: [
      "H₂S₂O₇ (oleum)",
      "2 H₂SO₄",
      "SO₂ + O₂ + H₂O",
      "Nereaguje"
    ],
    correct: 0,
    explanation: "Oxid sírový se v průmyslu rozpouští v kyselině sírové za vzniku olea (kyseliny disírové)."
  },
  {
    id: 11,
    intro: "Reakce oxidu sírového s vodou.",
    question: "H₂O + SO₃ → ???",
    options: [
      "H₂SO₃",
      "H₂SO₄",
      "H₂S + O₄",
      "Výbuch"
    ],
    correct: 1,
    explanation: "Oxid sírový je anhydridem kyseliny sírové. S vodou reaguje velmi prudce za vzniku H₂SO₄."
  }
];

const contactProcessSteps = [
  { id: 's1', text: "Spalování síry (nebo pražení pyritu)", formula: "S + O₂ → SO₂" },
  { id: 's2', text: "Čištění a vysoušení plynu", formula: "(odstranění katalytických jedů)" },
  { id: 's3', text: "Katalytická oxidace (kontakt)", formula: "2SO₂ + O₂ ⇌ 2SO₃ (kat. V₂O₅)" },
  { id: 's4', text: "Absorpce v konc. H₂SO₄", formula: "SO₃ + H₂SO₄ → H₂S₂O₇ (oleum)" },
  { id: 's5', text: "Ředění olea vodou", formula: "H₂S₂O₇ + H₂O → 2H₂SO₄" }
];

// --- COMPONENTS ---

const Header = ({ setView }) => (
  <header className="bg-slate-900 text-yellow-400 p-4 shadow-lg border-b-4 border-yellow-500">
    <div className="max-w-4xl mx-auto flex justify-between items-center">
      <div className="flex items-center space-x-2 cursor-pointer" onClick={() => setView('menu')}>
        <Atom size={32} />
        <h1 className="text-2xl font-bold tracking-wider">SÍRA MASTER</h1>
      </div>
      <button onClick={() => setView('menu')} className="text-sm bg-slate-800 px-3 py-1 rounded hover:bg-slate-700 transition">
        Hlavní menu
      </button>
    </div>
  </header>
);

const Menu = ({ setView }) => (
  <div className="max-w-4xl mx-auto p-6 grid grid-cols-1 md:grid-cols-2 gap-6 mt-8">
    <div onClick={() => setView('quiz')} className="bg-white p-6 rounded-xl shadow-md hover:shadow-xl transition cursor-pointer border-l-8 border-blue-500 group">
      <div className="flex justify-between items-center mb-4">
        <h2 className="text-xl font-bold text-slate-800">1. Vlastnosti a výskyt</h2>
        <BookOpen className="text-blue-500 group-hover:scale-110 transition" />
      </div>
      <p className="text-slate-600">Toxicita, využití síry, prvky VI.A skupiny.</p>
    </div>

    <div onClick={() => setView('nomenclature')} className="bg-white p-6 rounded-xl shadow-md hover:shadow-xl transition cursor-pointer border-l-8 border-purple-500 group">
      <div className="flex justify-between items-center mb-4">
        <h2 className="text-xl font-bold text-slate-800">2. Laboratoř vzorců</h2>
        <Beaker className="text-purple-500 group-hover:scale-110 transition" />
      </div>
      <p className="text-slate-600">Názvosloví sulfidů, síranů a oxidů z písemky.</p>
    </div>

    <div onClick={() => setView('reactions')} className="bg-white p-6 rounded-xl shadow-md hover:shadow-xl transition cursor-pointer border-l-8 border-red-500 group">
      <div className="flex justify-between items-center mb-4">
        <h2 className="text-xl font-bold text-slate-800">3. Reakční trenažér</h2>
        <Flame className="text-red-500 group-hover:scale-110 transition" />
      </div>
      <p className="text-slate-600">Doplňování produktů, Cu + H₂SO₄, neutralizace.</p>
    </div>

    <div onClick={() => setView('process')} className="bg-white p-6 rounded-xl shadow-md hover:shadow-xl transition cursor-pointer border-l-8 border-yellow-500 group">
      <div className="flex justify-between items-center mb-4">
        <h2 className="text-xl font-bold text-slate-800">4. Kontaktní způsob</h2>
        <RotateCcw className="text-yellow-500 group-hover:scale-110 transition" />
      </div>
      <p className="text-slate-600">Seřaď kroky výroby kyseliny sírové.</p>
    </div>
  </div>
);

// --- MODULE 1: QUIZ ---
const QuizModule = ({ setView }) => {
  const [currentQ, setCurrentQ] = useState(0);
  const [selected, setSelected] = useState(null);
  const [isCorrect, setIsCorrect] = useState(null);
  const [score, setScore] = useState(0);
  const [finished, setFinished] = useState(false);

  const handleAnswer = (index) => {
    if (selected !== null) return;
    setSelected(index);
    const correct = index === generalQuizData[currentQ].correct;
    setIsCorrect(correct);
    if (correct) setScore(score + 1);
  };

  const nextQuestion = () => {
    if (currentQ < generalQuizData.length - 1) {
      setCurrentQ(currentQ + 1);
      setSelected(null);
      setIsCorrect(null);
    } else {
      setFinished(true);
    }
  };

  if (finished) return <Results score={score} total={generalQuizData.length} setView={setView} title="Kvíz vlastností" />;

  const qData = generalQuizData[currentQ];

  return (
    <div className="max-w-2xl mx-auto mt-10 p-6 bg-white rounded-xl shadow-lg">
      <div className="mb-4 flex justify-between text-sm text-slate-500 font-bold">
        <span>Otázka {currentQ + 1}/{generalQuizData.length}</span>
        <span>Skóre: {score}</span>
      </div>
      <h3 className="text-xl font-bold mb-6 text-slate-800">{qData.question}</h3>
      <div className="space-y-3">
        {qData.options.map((opt, idx) => (
          <button
            key={idx}
            onClick={() => handleAnswer(idx)}
            className={`w-full text-left p-4 rounded-lg border-2 transition font-medium
              ${selected === null ? 'border-slate-200 hover:border-blue-400 hover:bg-blue-50' : ''}
              ${selected === idx && isCorrect ? 'border-green-500 bg-green-100 text-green-800' : ''}
              ${selected === idx && !isCorrect ? 'border-red-500 bg-red-100 text-red-800' : ''}
              ${selected !== null && idx === qData.correct && selected !== idx ? 'border-green-500 bg-green-50' : ''}
            `}
            disabled={selected !== null}
          >
            {opt}
          </button>
        ))}
      </div>
      {selected !== null && (
        <div className="mt-6 p-4 bg-slate-100 rounded-lg animate-fade-in">
          <div className="flex items-start gap-2">
            <Info className="text-blue-500 mt-1 flex-shrink-0" size={20} />
            <p className="text-slate-700">{qData.explanation}</p>
          </div>
          <button onClick={nextQuestion} className="mt-4 w-full bg-blue-600 text-white py-2 rounded-lg font-bold hover:bg-blue-700 transition flex justify-center items-center gap-2">
            {currentQ < generalQuizData.length - 1 ? 'Další otázka' : 'Dokončit'} <ArrowRight size={18} />
          </button>
        </div>
      )}
    </div>
  );
};

// --- MODULE 2: NOMENCLATURE ---
const NomenclatureModule = ({ setView }) => {
  const [cards, setCards] = useState([]);
  const [current, setCurrent] = useState(0);
  const [flipped, setFlipped] = useState(false);
  const [score, setScore] = useState(0);
  const [finished, setFinished] = useState(false);

  useEffect(() => {
    // Shuffle cards
    setCards([...nomenclatureData].sort(() => Math.random() - 0.5));
  }, []);

  const handleRating = (known) => {
    if (known) setScore(score + 1);
    if (current < cards.length - 1) {
      setFlipped(false);
      setTimeout(() => setCurrent(current + 1), 200);
    } else {
      setFinished(true);
    }
  };

  if (cards.length === 0) return <div>Načítání...</div>;
  if (finished) return <Results score={score} total={cards.length} setView={setView} title="Laboratoř vzorců" />;

  const card = cards[current];

  // Inline styles for 3D flip animation to ensure compatibility
  const containerStyle = {
    perspective: '1000px'
  };

  const flipperStyle = {
    width: '100%',
    height: '100%',
    transition: 'transform 0.6s',
    transformStyle: 'preserve-3d',
    position: 'relative',
    transform: flipped ? 'rotateY(180deg)' : 'rotateY(0deg)'
  };

  const frontStyle = {
    backfaceVisibility: 'hidden',
    position: 'absolute',
    top: 0,
    left: 0,
    width: '100%',
    height: '100%',
    zIndex: 2,
    transform: 'rotateY(0deg)'
  };

  const backStyle = {
    backfaceVisibility: 'hidden',
    position: 'absolute',
    top: 0,
    left: 0,
    width: '100%',
    height: '100%',
    transform: 'rotateY(180deg)'
  };

  return (
    <div className="max-w-md mx-auto mt-10 p-4">
       <div className="mb-4 text-center text-slate-500 font-bold">
        Karta {current + 1}/{cards.length}
      </div>
      
      {/* 3D Card Container */}
      <div 
        className="w-full h-64 cursor-pointer group"
        style={containerStyle}
        onClick={() => setFlipped(!flipped)}
      >
        {/* Flipper (Inner Container) */}
        <div style={flipperStyle} className="shadow-xl rounded-2xl">
          
          {/* Front Face */}
          <div style={frontStyle} className="bg-slate-800 text-yellow-400 flex flex-col items-center justify-center rounded-2xl border-4 border-yellow-500 p-4 text-center">
            <span className="text-sm uppercase tracking-widest text-slate-400 mb-2">Vzorec</span>
            <h3 className="text-4xl font-mono font-bold">{card.formula}</h3>
            <p className="text-xs text-slate-400 mt-8">(Klikni pro otočení)</p>
          </div>

          {/* Back Face */}
          <div style={backStyle} className="bg-white text-slate-800 flex flex-col items-center justify-center rounded-2xl border-4 border-slate-200 p-4 text-center">
            <span className="text-sm uppercase tracking-widest text-slate-400 mb-2">Název</span>
            <h3 className="text-2xl font-bold">{card.name}</h3>
          </div>

        </div>
      </div>

      {flipped && (
        <div className="mt-8 grid grid-cols-2 gap-4">
          <button onClick={() => handleRating(false)} className="bg-red-100 text-red-700 py-3 rounded-xl font-bold hover:bg-red-200 transition">
            Nevěděl jsem
          </button>
          <button onClick={() => handleRating(true)} className="bg-green-100 text-green-700 py-3 rounded-xl font-bold hover:bg-green-200 transition">
            Věděl jsem
          </button>
        </div>
      )}
    </div>
  );
};

// --- MODULE 3: REACTIONS ---
const ReactionModule = ({ setView }) => {
  // Reuse logic from Quiz but with reaction data
  const [currentQ, setCurrentQ] = useState(0);
  const [selected, setSelected] = useState(null);
  const [isCorrect, setIsCorrect] = useState(null);
  const [score, setScore] = useState(0);
  const [finished, setFinished] = useState(false);

  const handleAnswer = (index) => {
    if (selected !== null) return;
    setSelected(index);
    const correct = index === reactionData[currentQ].correct;
    setIsCorrect(correct);
    if (correct) setScore(score + 1);
  };

  const nextQuestion = () => {
    if (currentQ < reactionData.length - 1) {
      setCurrentQ(currentQ + 1);
      setSelected(null);
      setIsCorrect(null);
    } else {
      setFinished(true);
    }
  };

  if (finished) return <Results score={score} total={reactionData.length} setView={setView} title="Reakční trenažér" />;

  const qData = reactionData[currentQ];

  return (
    <div className="max-w-3xl mx-auto mt-10 p-6 bg-white rounded-xl shadow-lg border-t-8 border-red-500">
      <div className="mb-2 text-red-500 font-bold uppercase text-xs tracking-wider">Reakce {currentQ + 1}/{reactionData.length}</div>
      <div className="bg-slate-50 p-4 rounded-lg mb-6 border border-slate-200">
        <p className="text-slate-500 text-sm italic mb-1">{qData.intro}</p>
        <h3 className="text-2xl font-mono font-bold text-slate-800">{qData.question}</h3>
      </div>
      
      <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
        {qData.options.map((opt, idx) => (
          <button
            key={idx}
            onClick={() => handleAnswer(idx)}
            className={`text-left p-4 rounded-lg border-2 transition font-medium
              ${selected === null ? 'border-slate-200 hover:border-red-400 hover:bg-red-50' : ''}
              ${selected === idx && isCorrect ? 'border-green-500 bg-green-100 text-green-800' : ''}
              ${selected === idx && !isCorrect ? 'border-red-500 bg-red-100 text-red-800' : ''}
              ${selected !== null && idx === qData.correct && selected !== idx ? 'border-green-500 bg-green-50' : ''}
            `}
            disabled={selected !== null}
          >
            {opt}
          </button>
        ))}
      </div>
      {selected !== null && (
        <div className="mt-6">
          <p className="text-slate-700 bg-slate-100 p-3 rounded">{qData.explanation}</p>
          <button onClick={nextQuestion} className="mt-4 w-full bg-red-600 text-white py-2 rounded-lg font-bold hover:bg-red-700 transition">
            Další reakce
          </button>
        </div>
      )}
    </div>
  );
};

// --- MODULE 4: CONTACT PROCESS ---
const ProcessModule = ({ setView }) => {
  const [items, setItems] = useState([]);
  const [finished, setFinished] = useState(false);
  const [score, setScore] = useState(0);

  useEffect(() => {
    // Shuffle initially
    setItems([...contactProcessSteps].sort(() => Math.random() - 0.5));
  }, []);

  const moveItem = (index, direction) => {
    if (finished) return;
    const newItems = [...items];
    if (direction === 'up' && index > 0) {
      [newItems[index], newItems[index - 1]] = [newItems[index - 1], newItems[index]];
    } else if (direction === 'down' && index < newItems.length - 1) {
      [newItems[index], newItems[index + 1]] = [newItems[index + 1], newItems[index]];
    }
    setItems(newItems);
  };

  const checkOrder = () => {
    let correctCount = 0;
    items.forEach((item, index) => {
      if (item.id === contactProcessSteps[index].id) correctCount++;
    });
    
    // Calculate final score logic
    const isPerfect = correctCount === contactProcessSteps.length;
    setScore(correctCount); // Simple score: 1 point per correct position
    setFinished(true);
  };

  return (
    <div className="max-w-2xl mx-auto mt-10 p-6 bg-white rounded-xl shadow-lg border-t-8 border-yellow-500">
      <h2 className="text-2xl font-bold mb-2 text-slate-800">Kontaktní způsob výroby H₂SO₄</h2>
      <p className="text-slate-600 mb-6">Seřaďte kroky výroby kyseliny sírové tak, jak jdou za sebou.</p>

      <div className="space-y-2">
        {items.map((item, index) => (
          <div key={item.id} className={`p-4 rounded-lg border-2 flex justify-between items-center transition-all ${finished ? (item.id === contactProcessSteps[index].id ? 'border-green-500 bg-green-50' : 'border-red-500 bg-red-50') : 'border-slate-200 bg-slate-50'}`}>
            <div>
              <span className="font-bold mr-3 text-slate-400">#{index + 1}</span>
              <span className="font-bold text-slate-800">{item.text}</span>
              <div className="text-xs text-slate-500 font-mono mt-1">{item.formula}</div>
            </div>
            {!finished && (
              <div className="flex flex-col gap-1">
                <button onClick={() => moveItem(index, 'up')} disabled={index === 0} className="p-1 hover:bg-slate-200 rounded disabled:opacity-30">▲</button>
                <button onClick={() => moveItem(index, 'down')} disabled={index === items.length - 1} className="p-1 hover:bg-slate-200 rounded disabled:opacity-30">▼</button>
              </div>
            )}
            {finished && (
              item.id === contactProcessSteps[index].id ? <CheckCircle className="text-green-500" /> : <XCircle className="text-red-500" />
            )}
          </div>
        ))}
      </div>

      {!finished ? (
        <button onClick={checkOrder} className="mt-6 w-full bg-yellow-500 text-white py-3 rounded-lg font-bold hover:bg-yellow-600 transition shadow-md">
          Zkontrolovat pořadí
        </button>
      ) : (
        <div className="mt-6 text-center">
          <p className="text-lg font-bold mb-4">Máš {score} z {contactProcessSteps.length} kroků správně!</p>
          <button onClick={() => setView('menu')} className="bg-slate-800 text-white px-6 py-2 rounded-lg hover:bg-slate-700 transition">
            Zpět do menu
          </button>
        </div>
      )}
    </div>
  );
};

// --- SHARED: RESULTS ---
const Results = ({ score, total, setView, title }) => {
  const percentage = Math.round((score / total) * 100);
  
  return (
    <div className="max-w-md mx-auto mt-16 p-8 bg-white rounded-2xl shadow-xl text-center">
      <Trophy className="mx-auto text-yellow-500 mb-4" size={64} />
      <h2 className="text-2xl font-bold text-slate-800 mb-2">{title} dokončen!</h2>
      <div className="text-6xl font-black text-slate-900 mb-4">{percentage}%</div>
      <p className="text-slate-500 mb-8">Správně {score} z {total}</p>
      
      <div className="flex flex-col gap-3">
        <button onClick={() => window.location.reload()} className="w-full bg-blue-100 text-blue-700 py-3 rounded-xl font-bold hover:bg-blue-200 transition">
          Zkusit znovu
        </button>
        <button onClick={() => setView('menu')} className="w-full bg-slate-800 text-white py-3 rounded-xl font-bold hover:bg-slate-700 transition">
          Zpět do menu
        </button>
      </div>
    </div>
  );
};

// --- MAIN APP ---
const App = () => {
  const [view, setView] = useState('menu');

  return (
    <div className="min-h-screen bg-slate-100 pb-10 font-sans">
      <Header setView={setView} />
      
      {view === 'menu' && <Menu setView={setView} />}
      {view === 'quiz' && <QuizModule setView={setView} />}
      {view === 'nomenclature' && <NomenclatureModule setView={setView} />}
      {view === 'reactions' && <ReactionModule setView={setView} />}
      {view === 'process' && <ProcessModule setView={setView} />}

      <footer className="text-center text-slate-400 mt-12 text-sm">
        Vytvořeno pro procvičení učiva chemie II. ročníku gymnázia.
        <br/>
        Vychází z testu VIA.docx
      </footer>
    </div>
  );
};

export default App;
