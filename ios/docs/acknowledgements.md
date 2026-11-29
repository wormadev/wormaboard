# Acknowledgements

Part of [Hex for iPhone](../README.md).

The app shows these under Settings › Acknowledgements (`HEXMobile/AcknowledgementsView.swift`).

- **Google Books Ngram data:** Spatial autocorrect's word and word-pair frequencies,
  German's capitalisation shares and French's list of words outside its model come from the Google Books Ngram Viewer data, version 3
  (2020), by Google, licensed under
  [Creative Commons Attribution 3.0](https://creativecommons.org/licenses/by/3.0/). Counts
  are summed over 1980–2019 and kept only for words in the lists below.
- **SCOWL:** English words are checked against SCOWL (Spell Checker Oriented Word Lists)
  and VarCon by Kevin Atkinson, sizes up to 70 (<http://wordlist.aspell.net/>). Copyright
  2000-2018 by Kevin Atkinson. Permission to use, copy, modify, distribute and sell these
  word lists, the associated scripts, the output created from the scripts, and its
  documentation for any purpose is hereby granted without fee, provided that the above
  copyright notice appears in all copies and that both that copyright notice and this
  permission notice appear in supporting documentation. Kevin Atkinson makes no
  representations about the suitability of this array for any purpose. It is provided
  "as is" without express or implied warranty. SCOWL's inflections come from WordNet 1.6,
  Copyright 1997 by Princeton University, all rights reserved, provided "as is" without
  warranties (the full notice is in the app); its other sources are public domain.
- **Leipzig Corpora Collection:** English words newer than the books and their spellings
  ("ChatGPT", "TikTok") come from the [Leipzig Corpora Collection](https://wortschatz-leipzig.de/en/download)'s
  English news downloads for 2023, 2024 and 2025, Leipzig University and the Saxon Academy
  of Sciences and Humanities in Leipzig (D. Goldhahn, T. Eckart and U. Quasthoff, LREC 2012),
  licensed under [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/).
  Hex keeps only word counts, how many sites use each word and its spellings.
- **LDNOOBW:** The keyboard's suggestion filter uses the
  [List of Dirty, Naughty, Obscene, and Otherwise Bad Words](https://github.com/LDNOOBW/List-of-Dirty-Naughty-Obscene-and-Otherwise-Bad-Words/tree/5faf2ba42d7b1c0977169ec3611df25a3c08eb13)
  (LDNOOBW), © 2012–2020 Shutterstock, Inc., and contributors: its English, Spanish,
  German and Norwegian lists, licensed under
  [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/).
  Hex lowercased and classified the entries, omitted ordinary, medical and search-only
  terms, and added common slurs, inflections and spelling variants.
- **Parakeet V2:** Hex dictates English with NVIDIA's
  [Parakeet TDT 0.6B v2](https://huggingface.co/nvidia/parakeet-tdt-0.6b-v2), licensed under
  [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/),
  downloaded as FluidInference's
  [Core ML conversion](https://huggingface.co/FluidInference/parakeet-tdt-0.6b-v2-coreml)
  (CC BY 4.0, encoder weights at reduced precision), used unchanged.
- **Parakeet Ultra:** Settings › Dictation › Model: Multilingual downloads
  [Parakeet Ultra](https://huggingface.co/moondream/parakeet-ultra) by Moondream, a
  post-training of NVIDIA's
  [Parakeet TDT 0.6B v3](https://huggingface.co/nvidia/parakeet-tdt-0.6b-v3), both licensed
  under [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/),
  as FluidInference's [Core ML conversion](https://huggingface.co/FluidInference/parakeet-ultra-coreml)
  (revision `95eaa59`: 8-bit integer encoder weights, decoder and joint re-exported), used
  unchanged.
- **Leipzig Corpora Collection:** the Arabic keyboard's word and word-pair frequencies come
  from the Leipzig Corpora Collection's Arabic corpora `ara_news_2020_1M`, `ara_news_2022_1M`
  and `ara_wikipedia_2021_1M`, by the Natural Language Processing Group, Leipzig University,
  whose downloadable corpora are licensed under
  [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/)
  (<https://wortschatz.uni-leipzig.de/en/usage>). Hex counts their words without tashkeel and
  keeps the 150,000 commonest. D. Goldhahn, T. Eckart and U. Quasthoff: Building Large
  Monolingual Dictionaries at the Leipzig Corpora Collection: From 100 to 200 Languages
  (LREC 2012).
- **OpenSubtitles:** as many words again of everyday Arabic come from the OpenSubtitles 2018
  corpus (<https://www.opensubtitles.org>) as compiled by OPUS (<https://opus.nlpl.eu>), the
  first 300 MB of its Arabic monolingual text (`scripts/build-arabic-typing-model.py`).
  P. Lison and J. Tiedemann: OpenSubtitles2016: Extracting Large Parallel Corpora from Movie
  and TV Subtitles (LREC 2016).
- **Twitter Gulf Arabic dialect and wordfreq:** the Arabic keyboard's Kuwaiti and Gulf chat
  words (`scripts/ar-gulf-words.tsv`) take their frequencies from Twitter Gulf Arabic dialect
  2018-2020 by Ahmed Sabir
  (<https://huggingface.co/datasets/AhmedSSabir/Gulf-Arabic-Tweets-2018-2020>, revision
  `b549bc3`), licensed under
  [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/), and from
  wordfreq 3.1.1 by Robyn Speer (<https://github.com/rspeer/wordfreq>), whose data is licensed
  under [Creative Commons Attribution-ShareAlike 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
- **RLA-ES:** Spanish words are checked against RLA-ES, the Spanish spelling dictionaries
  for LibreOffice by Santiago Bosio and contributors (Spain and Mexico), used under the
  [Mozilla Public License 1.1](https://www.mozilla.org/en-US/MPL/1.1/)
  (<https://github.com/sbosio/rla-es>).

Polish's three entries show while the keyboard bundles `pl.hextm`
(`AcknowledgementsView.polishEntries`):

- **National Corpus of Polish n-grams:** Polish word and word-pair frequencies come from
  the n-grams of NKJP's balanced subcorpus (Institute of Computer Science, Polish Academy
  of Sciences; <http://zil.ipipan.waw.pl/NKJPNGrams>), made available under a
  [Creative Commons Attribution](https://creativecommons.org/licenses/by/) licence (the page
  names no version).
- **ParlaMint:** which Polish spellings are missing their marks, and which words are names, is
  checked against the Polish part of ParlaMint 5.0 (Erjavec et al., CLARIN.SI, <http://hdl.handle.net/11356/2004>),
  licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- **PoliMorf:** Polish words are checked against PoliMorf 2018-07-23
  (<http://hdl.handle.net/11321/577>), under the 2-clause BSD licence whose notice the app
  reproduces in full: portions copyright © 2011 Marek Futrega, Piotr Gackiewicz, Mirosław
  Prywata, Włodzimierz Macewicz, Marcin Miłkowski; © 2007–2018 Zygmunt Saloni, Włodzimierz
  Gruszczyński, Marcin Woliński, Robert Wołosz, Danuta Skowrońska; © 2011–2018 Institute of
  Computer Science, Polish Academy of Sciences.
