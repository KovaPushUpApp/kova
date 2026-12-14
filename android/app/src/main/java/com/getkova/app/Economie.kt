package com.getkova.app

/**
 * L'économie de l'annuel par rapport à 52 semaines d'hebdomadaire, en pour cent.
 * Calculée à partir des vrais prix de Google Play (en micro-unités), pour rester
 * juste dans chaque pays et si les prix changent. Arrondie vers le bas pour ne
 * jamais exagérer. Nulle s'il n'y a pas d'économie.
 */
object Economie {
    fun pourcentage(annuelMicros: Long, hebdoMicros: Long): Int? {
        if (annuelMicros <= 0 || hebdoMicros <= 0) return null
        val surUnAn = hebdoMicros * 52
        if (annuelMicros >= surUnAn) return null
        val pourcentage = ((surUnAn - annuelMicros) * 100 / surUnAn).toInt()
        return pourcentage.takeIf { it >= 1 }
    }
}
