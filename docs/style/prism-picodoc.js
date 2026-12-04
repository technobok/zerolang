// Picodoc, for the examples in the documentation. NAME is the characters that the
// name of a macro or an argument may hold.
(function () {
    var NAME = '[A-Za-z0-9.!#$%&*+\\-/<=>?@^_|~]+';
    var QUOTED = '"(?:[^"\\\\]|\\\\[\\s\\S])*"';
    Prism.languages.picodoc = {
        'string': [
            { pattern: /("{3,})(?!")[\s\S]*?[^"]\1(?!")/, greedy: true },
            { pattern: new RegExp('(\\[' + NAME + '\\s+|:\\s*)' + QUOTED), lookbehind: true, greedy: true }
        ],
        'comment': /\[#(?=[\s\]])[^\[\]]*\]/,
        'escape': /\\(?:[\\"\[\]:nt]|x[0-9a-fA-F]{2}|u[0-9a-fA-F]{6})/,
        'call': {
            pattern: new RegExp('\\[' + NAME + '(?:\\s+' + NAME + ':(?:\\s*' + NAME + '(?=[\\s\\]]))?)*'),
            inside: {
                'keyword': { pattern: new RegExp('^(\\[)' + NAME), lookbehind: true },
                'attr-name': new RegExp(NAME + '(?=:)'),
                'punctuation': /[\[:]/
            }
        },
        // an argument after a string, such as `expect:` after a body
        'attr-name': new RegExp('^\\s*' + NAME + '(?=:\\s*$)'),
        'punctuation': /[\[\]]/
    };
})();
