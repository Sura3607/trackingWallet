import { describe, expect, it } from 'vitest';

import { getContrastTextColor, getContrastIconColor } from '@/lib/color.ts';

describe('getContrastTextColor', () => {
    it('returns black for a light background', () => {
        expect(getContrastTextColor('edddcd')).toBe('000000');
    });

    it('returns white for a dark background', () => {
        expect(getContrastTextColor('112233')).toBe('ffffff');
    });
});

describe('getContrastIconColor', () => {
    it('uses a matching dark blue icon for the default light background', () => {
        expect(getContrastIconColor('dceafb')).toBe('26496c');
    });

    it('lightens default and custom dark backgrounds with the same opacity', () => {
        expect(getContrastIconColor('26496c')).toBe('ffffff99');
        expect(getContrastIconColor('7f5e4b')).toBe('ffffff99');
    });
});
