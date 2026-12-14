package com.getkova.app

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

/** Le badge d'économie du paywall : jamais plus que la vraie économie. */
class EconomieTest {
    @Test
    fun lesPrixDeKova() {
        // 29,99 par an contre 4,99 x 52 = 259,48 : 88,4 % d'économie.
        assertEquals(88, Economie.pourcentage(29_990_000, 4_990_000))
    }

    @Test
    fun arrondiVersLeBas() {
        assertEquals(50, Economie.pourcentage(52_000_000, 2_000_000))
        assertEquals(49, Economie.pourcentage(53_000_000, 2_000_000))
    }

    @Test
    fun pasDeBadgeSansEconomie() {
        assertNull(Economie.pourcentage(104_000_000, 2_000_000))
        assertNull(Economie.pourcentage(200_000_000, 2_000_000))
        assertNull(Economie.pourcentage(30_000_000, 0))
        assertNull(Economie.pourcentage(0, 5_000_000))
    }
}
