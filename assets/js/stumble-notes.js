(() => {
    const list = document.getElementById("stumble-notes");
    const selected = [];
    const seen = new Set();

    for (const templateId of ["stumble-preferred", "stumble-other"]) {
        const template = document.getElementById(templateId);
        const rows = Array.from(template.content.children);
        while (rows.length && selected.length < 3) {
            const index = Math.floor(Math.random() * rows.length);
            const [row] = rows.splice(index, 1);
            const url = row.querySelector("a").href;
            if (seen.has(url)) continue;
            seen.add(url);
            selected.push(row);
        }
    }

    list.replaceChildren(...selected);
})();
