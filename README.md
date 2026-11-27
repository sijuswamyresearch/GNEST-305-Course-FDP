# FDP course material: Mathematics for AI and Data Science (GNEST305, Days 4 and 5)

A Quarto website (editable `.qmd` chapters) plus four standalone Colab notebooks.

## Edit
| To change | Edit |
|---|---|
| Lesson content, examples, exercises | the matching `.qmd` file (`01-representation.qmd` ... `08-process.qmd`) |
| Menu, sidebar order, theme | `_quarto.yml` |
| Your GitHub user and repo name (used by every Colab link) | `_variables.yml` |
| Colours and small styling | `styles.css` |
| Session timings | `plan.qmd` |

Writing patterns used in the chapters: `::: {#thm-name}` theorem, `::: {.proof}` proof, `::: {#exm-name}` example, `::: {#exr-name}` exercise, `::: {.callout-tip collapse="true"}` hidden solution, `::: {.callout-note .facilitator}` facilitator note, and ```` ```{python} ```` for code that runs when the site is built.

## Slides
Every chapter (`01` to `08`) is also a slide deck, built from the same `.qmd`. Decks are listed on the *Slides* page and linked from each chapter page.

| You want to | Do this |
|---|---|
| Add content only for the slides | Wrap it: `::::: {.content-visible when-format="revealjs"}` ... `:::::`. Put `## Title` lines inside to make slides. It never shows in the HTML page. |
| Add content only for the HTML page | Wrap it in `.content-hidden when-format="revealjs"` |
| Add speaker notes | `::: notes` inside a slide-only block |
| Stop a block from starting its own slide | Add the class `.keep-together` to the div |
| Change the automatic slide splitting (theorem, proof, example, exercise and code cells each get a slide; facilitator notes become speaker notes; solutions become click-to-reveal) | `slides.lua` |
| Change the slide look and shortcuts | `slides.scss` and the `revealjs:` block in `_quarto.yml` |

In a deck: arrows move, **S** opens the speaker view (facilitator notes), **B** the chalkboard, **O** the overview. Add `?print-pdf` to a deck's address and print from the browser to get a PDF handout.

## Preview locally
1. Install [Quarto](https://quarto.org/docs/get-started/) and `pip install -r requirements.txt`.
2. Run `quarto preview`. The page reloads as you save.

## Publish on GitHub Pages
1. Put your user and repo name in `_variables.yml`, create a public repo, push this folder to `main`.
2. In the repo: Settings > Pages > Build and deployment > Source: **GitHub Actions**.
3. Each push to `main` runs `.github/workflows/publish.yml`, renders the site and publishes it at `https://<user>.github.io/<repo>/`.

## Notes
- The notebooks in `notebooks/` are plain `.ipynb` files. Quarto copies them as they are and does not render them.
- `freeze: auto` stores executed results in `_freeze/`. Commit that folder; it lets the build skip chapters you did not change.
