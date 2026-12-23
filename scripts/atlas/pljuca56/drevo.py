"""Pljuča 56, korak 2: dihalno in žilni drevesi. Dve različici: »c« (celota, prostorska) in »p« (prerez, leži v ravnini z = 0).
Glavna debla so vpisana ročno po anatomiji; naprej se bronhij deli prostor zapolnjujoče (Tawhai), arterija in vena pa sta najcenejši poti po
polju cene: arterija teče ob bronhiju, vena po sredini med bronhiji (med segmenti). Raba: python drevo.py <mapa>  → drevo.pkl, drevo.png"""
import sys, pickle, numpy as np
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter1d as g1, minimum_filter1d, maximum_filter1d
from scipy.spatial import cKDTree
from skimage.graph import MCP_Geometric
from orodja import *
from reznji import GL, REZNJI, korenina
import vene

N = lambda *P: noter(np.array(P, float))  # točke v telesnih koordinatah
# segment: (reženj, ime vozlišča bronhija, arterije, vene, smer/končna točka v telesnih koordinatah)
SEG = {
    "d1": ("desni-zgornji", "Apical segmental bronchus of right lung (BI)", "Apical segmental artery of right lung", "Apical vein of right lung", (-42, 78, -22)),
    "d2": ("desni-zgornji", "Posterior segmental bronchus of right lung (BII)", "Posterior segmental artery of right lung", "Posterior vein of right lung", (-62, 44, -45)),
    "d3": ("desni-zgornji", "Anterior segmental bronchus of right lung (BIII)", "Anterior segmental artery of right lung", "Anterior vein of right lung", (-60, 32, 22)),
    "d4": ("desni-srednji", "Lateral segmental bronchus of right lung (BIV)", "Lateral segmental artery of right lung", "Lateral vein of right lung", (-82, -22, 10)),
    "d5": ("desni-srednji", "Medial segmental bronchus of right lung (BV)", "Medial segmental artery of right lung", "Medial vein of right lung", (-52, -30, 34)),
    "d6": ("desni-spodnji", "Superior segmental bronchus of right lung (BVI)", "Superior segmental artery of right lung", "Superior vein of right lung", (-56, 6, -64)),
    "d7": ("desni-spodnji", "Medial basal segmental bronchus of right lung (BVII)", "Medial basal segmental artery of right lung", "Medial basal vein of right lung", (-30, -52, -34)),
    "d8": ("desni-spodnji", "Anterior basal segmental bronchus of right lung (BVIII)", "Anterior basal segmental artery of right lung", "Anterior basal vein of right lung", (-88, -58, -4)),
    "d9": ("desni-spodnji", "Lateral basal segmental bronchus of right lung (BIX)", "Lateral basal segmental artery of right lung", "Superior basal vein of right lung", (-92, -66, -36)),
    "d10": ("desni-spodnji", "Posterior basal segmental bronchus of right lung (BX)", "Posterior basal segmental artery of right lung", "Inferior basal vein of right lung", (-58, -74, -66)),
    "l1": ("levi-zgornji", "Apicoposterior segmental bronchus of left lung (BI+BII)", "Apical segmental artery of left lung", "Apicoposterior vein of left lung", (54, 74, -28)),
    "l3": ("levi-zgornji", "Anterior segmental bronchus of left lung (BIII)", "Anterior segmental artery of left lung", "Anterior vein of left lung", (68, 38, 18)),
    "l4": ("levi-zgornji", "Superior lingular segmental bronchus of left lung (BIV)", "Superior lingular artery of left lung", "Superior lingular vein of left lung", (86, -2, 24)),
    "l5": ("levi-zgornji", "Inferior lingular segmental bronchus of left lung (BV)", "Inferior lingular artery of left lung", "Inferior lingular vein of left lung", (82, -30, 40)),
    "l6": ("levi-spodnji", "Superior segmental bronchus of left lung (BVI)", "Superior segmental artery of left lung", "Superior vein of left lung", (62, 2, -66)),
    "l7": ("levi-spodnji", "Medial basal segmental bronchus of left lung (BVII)", "Medial basal segmental artery of left lung", "Medial basal vein of left lung", (54, -52, -28)),
    "l8": ("levi-spodnji", "Anterior basal segmental bronchus of left lung (BVIII)", "Anterior basal segmental artery of left lung", "Anterior basal vein of left lung", (92, -56, 2)),
    "l9": ("levi-spodnji", "Lateral basal segmental bronchus of left lung (BIX)", "Lateral basal segmental artery of left lung", "Superior basal vein of left lung", (98, -64, -28)),
    "l10": ("levi-spodnji", "Posterior basal segmental bronchus of left lung (BX)", "Posterior basal segmental artery of left lung", "Inferior basal vein of left lung", (66, -74, -58)),
}
# ---- celota: ročna debla (telesne koordinate, zunanji polmeri); segment: (točke od lobarnega bronhija, polmer na začetku)
C_BR = {
    "sapnik": ([(1, 146, 0), (1, 120, -6), (1.5, 90, -13), (2, 66, -19), (2, 50, -23)], [9.6, 9.6, 9.5, 9.5, 9.2]),
    "desni-glavni": ([(2, 54, -22), (-1.5, 46, -23.5), (-8, 38, -25), (-14, 28.5, -26.3), (-18, 21, -26.8)], [8.6, 7.9, 7.5, 7.2, 6.8]),
    "intermedius": ([(-16.5, 24, -26.6), (-21.5, 13, -27.3), (-25.5, 3, -28.3), (-28.5, -7, -29.4)], [6.5, 6.1, 5.8, 5.5]),
    "d-zgornji": ([(-14.5, 25, -26.4), (-22, 26.5, -27), (-29, 29, -27), (-36, 32, -26.5)], [5.5, 5.2, 4.9, 4.6]),
    "d-srednji": ([(-24.5, 5, -28), (-30, -2, -21), (-38, -8, -11)], [4.6, 4.0, 3.7]),
    "d-spodnji": ([(-27.5, -4, -29.3), (-33, -17, -34), (-42, -30, -36)], [5.4, 5.0, 4.4]),
    "levi-glavni": ([(2, 54, -22), (6, 46, -23.5), (17, 34, -25.5), (30, 23, -27.5), (42, 12, -29)], [8.4, 7.2, 6.5, 6.2, 6.0]),
    "l-zgornji": ([(36, 18, -28), (46, 18, -25), (56, 21, -20)], [5.2, 4.9, 4.5]),
    "l-spodnji": ([(41, 13, -29), (48, 0, -33), (57, -16, -36), (65, -30, -36)], [5.5, 5.2, 4.9, 4.4]),
}
C_SEG = {"d1": ([(-32, 30, -27), (-37, 44, -25)], 3.2), "d2": ([(-34, 31, -26.7), (-46, 35, -34)], 3.0), "d3": ([(-34, 31, -26.7), (-46, 32, -14)], 3.1), "d4": ([(-35, -6, -14.5), (-48, -12, -6)], 2.7), "d5": ([(-35, -6, -14.5), (-42, -14, 5)], 2.7),
    "d6": ([(-28.5, -7, -30.5), (-37, -4, -44)], 3.0), "d7": ([(-33, -17, -34), (-34, -32, -36)], 2.6), "d8": ([(-39, -26, -36), (-55, -38, -26)], 2.9), "d9": ([(-41, -29, -36), (-58, -42, -38)], 2.9), "d10": ([(-40, -28, -36), (-48, -46, -48)], 3.1),
    "l1": ([(53, 20, -21), (55, 36, -22)], 3.3), "l3": ([(52, 20, -22), (62, 28, -8)], 3.0), "l4": ([(50, 19, -24), (62, 13, -12), (72, 6, 0)], 2.6), "l5": ([(56, 16, -17), (66, 2, 6)], 2.4), "l6": ([(47, 2, -33), (53, 1, -48)], 3.0), "l7": ([(57, -16, -36), (56, -32, -32)], 2.5), "l8": ([(62, -25, -36), (77, -36, -22)], 2.9), "l9": ([(64, -28, -36), (81, -42, -34)], 2.9), "l10": ([(63, -27, -36), (66, -46, -48)], 3.1)}
# žile: osrednja debla in začetka vsakega pljučnega krila
C_AR = {"deblo": ([(15, -15, 26), (15, -2, 20.5), (13, 12, 12), (11, 23, 3)], [11.6, 10.8, 10.4, 10.2]), "leva": ([(12, 20, 6), (17, 30, -2), (26, 38, -11), (36, 41, -20), (45, 36, -31), (51.5, 24, -38), (57, 9, -40), (61, -4, -41)], [9.6, 8.8, 8.0, 7.4, 6.7, 6.0, 5.2, 4.4]), "desna": ([(12, 20, 6), (5, 26, -2), (-6, 25, -8), (-19, 19, -10), (-32, 14, -12)], [9.4, 8.4, 7.8, 7.2, 6.4])}
C_VE = {"d-zg": ([(-1, -1, -25), (-10, 1, -18), (-21, 5, -8), (-33, 8, 2)], [5.6, 5.0, 4.6, 4.2]), "d-sp": ([(-4, -15, -40), (-14, -17, -42), (-28, -21, -45)], [5.4, 4.9, 4.4]), "l-zg": ([(20, 3, -20), (28, 7, -15), (38, 13, -8), (49, 18, -3)], [5.4, 4.9, 4.5, 4.1]), "l-sp": ([(22, -14.5, -41), (32, -17, -43), (46, -21, -46)], [5.2, 4.8, 4.2])}
# ---- prerez: vse v ravnini (x, y delovnega okvira); presečeni žili v hilusu sta obroča
P_BR = {
    "sapnik": ([(1, 143), (1, 118), (1.5, 90), (2, 66), (2, 52)], [9.6, 9.6, 9.5, 9.5, 9.4]),
    "desni-glavni": ([(2, 56), (-2, 47), (-8.5, 38), (-14.5, 28.5), (-18.5, 21)], [9.0, 8.0, 7.6, 7.2, 6.8]),
    "intermedius": ([(-17, 24), (-21.7, 13), (-25.7, 3), (-29, -7)], [6.5, 6.1, 5.8, 5.5]),
    "d-zgornji": ([(-14.5, 24.5), (-22, 25.5), (-29.5, 28), (-38, 32)], [5.6, 5.2, 4.9, 4.6]), "d-srednji": ([(-25, 5), (-35, 1), (-48, -1.5)], [4.5, 4.0, 3.5]), "d-spodnji": ([(-28, -4), (-35.5, -19), (-45, -33)], [5.5, 5.1, 4.5]),
    "levi-glavni": ([(2, 56), (7, 47), (18, 36), (31, 25), (43, 14)], [8.8, 7.4, 6.6, 6.3, 6.1]),
    "l-zgornji": ([(34.5, 22), (47, 24.5), (58, 29.5)], [5.3, 5.0, 4.6]), "l-spodnji": ([(42, 15), (50, 1), (59, -16), (66, -31)], [5.6, 5.3, 5.0, 4.4]),
}
P_SEG = {"d1": ([(-34, 30.5), (-38, 46), (-41, 62)], 3.4, (-44, 86)), "d2": ([(-36, 31), (-49, 38), (-58, 45)], 3.1, (-74, 56)), "d3": ([(-36, 31), (-50, 29), (-62, 25)], 2.9, (-84, 21)), "d4": ([(-46, -1), (-62, 0)], 2.8, (-96, 1)), "d5": ([(-45, -1), (-60, -8)], 2.5, (-90, -16)),
    "d6": ([(-29, -6), (-42, -19), (-55, -28)], 2.7, (-98, -40)), "d7": ([(-34, -17), (-36, -36)], 2.7, (-33, -64)), "d8": ([(-42, -29), (-68, -38)], 3.0, (-108, -58)), "d9": ([(-44, -32), (-62, -42.5), (-78, -52)], 2.9, (-106, -92)), "d10": ([(-43, -30), (-46.5, -45)], 3.0, (-50, -62)),
    "l1": ([(55, 28), (57, 44), (55, 58)], 3.4, (50, 83)), "l3": ([(56, 28.5), (68, 40)], 3.0, (79, 52)), "l4": ([(53, 27), (69, 28.5), (81, 24)], 2.7, (93, 14)), "l6": ([(50, 0), (62, -8), (73, -15.5)], 2.8, (98, -25)), "l7": ([(58, -14), (56, -34)], 2.7, (53, -64)), "l8": ([(62, -22), (80, -35)], 3.0, (104, -50)), "l9": ([(65, -29), (77, -40), (89, -51)], 2.9, (106, -82)), "l10": ([(64, -28), (66, -48)], 3.0, (70, -64))}
# žilna debla prereza: (točke x, y, z; polmeri; dolžina odprtega dela, prerezanega v ravnini; režnji). Za odprtim delom se steblo zapre in leže na rezno ploskev.
P_AR = {"desna": ([(-23.5, 21.5, 7), (-28, 17.5, 4.2), (-32, 10.5, 1.2), (-36.3, 0, .6), (-40, -8, 0), (-44, -15, -.6)], [4.4, 4.3, 3.9, 3.3, 2.9, 2.3], -11.0, ("desni-zgornji", "desni-srednji", "desni-spodnji")),
        "leva": ([(20.5, 38.5, 7.5), (27.5, 42, 5.6), (35, 42.6, 2.6), (41.8, 40, -1), (46.3, 35.8, -4.6), (49.6, 30.4, -8.4), (52.3, 24.8, -9.4), (54.6, 19.4, -6.0), (56.9, 13.4, -1.4), (59.8, 5.5, 0), (63, -3.5, 0), (67, -12, -.6)], [4.5, 4.4, 4.2, 4.05, 3.95, 3.85, 3.75, 3.65, 3.5, 3.2, 2.8, 2.2], -12.0, ("levi-zgornji", "levi-spodnji"))}  # leva: v loku čez levi glavni bronhij, za zgornjim lobarnim bronhijem (enaka debelina in smer na obeh straneh) in ob spodnjem navzdol
# zgornji veni ležita pred arterijo in bronhijem (z > 0) in sta odrezani ob pljučni korenini (dolžina < 0: prost konec s svetlino te dolžine); 0 = veja druge vene (pritok), ki se pod ostrim kotom pridruži deblu; proti hilusu se debelina veča
P_VE = {"d-zg": ([(-10.5, 2.5, 6.5), (-19, 4.5, 7), (-27, 7.5, 7.6), (-34.5, 12, 7.6), (-41, 19, 6.8), (-46, 28, 5), (-49.5, 38, 3), (-51.5, 48, .6), (-51.5, 57, -.6), (-54, 66, -.6), (-53, 74, -.6)], [3.8, 3.7, 3.5, 3.0, 2.6, 2.3, 1.9, 1.6, 1.3, 1.0, 0.7], -14.0, ("desni-zgornji",)),
        "d-vr": ([(-39.5, 17, 7), (-42.6, 24.5, 6.2), (-42, 33, 5), (-38.5, 41, 4), (-34, 49, 1.5), (-31, 58, -.5), (-31.5, 67, -.6), (-29, 76, -.6)], [2.1, 2.0, 1.8, 1.6, 1.4, 1.2, 1.0, 0.6], 0, ("desni-zgornji",)),
        "d-an": ([(-34.5, 12, 7.6), (-42, 16.5, 6), (-52, 19.5, 2.8), (-62, 19.6, .2), (-71, 17.8, -.6)], [2.4, 2.2, 1.9, 1.5, 0.7], 0, ("desni-zgornji",)),
        "d-sr": ([(-28, 8, 7.6), (-36, 7.4, 7.2), (-43.5, 4.6, 6.4), (-50, 1.5, 5), (-58, -2.8, 2.2), (-66, -5.2, -.2), (-72, -6.3, -.8)], [2.6, 2.4, 2.3, 2.2, 1.9, 1.6, 0.7], 0, ("desni-srednji",)),
        "d-sp": ([(-17, -13.5, 3), (-23.5, -17.5, 4), (-30, -23.5, 5), (-35.5, -30, 5.5), (-39, -38, 3.6), (-41, -47, .6), (-42, -57, -.6), (-41.5, -65, -.6)], [3.7, 3.6, 3.3, 2.9, 2.3, 1.8, 1.2, 0.8], -12.0, ("desni-spodnji",)),
        "d-s6": ([(-27, -20.5, 4.6), (-35.5, -22.5, 6), (-45, -22, 5), (-54, -22.8, 2.4), (-63, -25, -.2), (-72, -28, -.6)], [2.4, 2.2, 2.0, 1.7, 1.4, 0.6], 0, ("desni-spodnji",)),
        "d-ba": ([(-36.5, -31.5, 5.3), (-44, -39.5, 4.6), (-54, -46.5, 3), (-65.5, -53, .4), (-77.5, -59.8, -.4), (-88.5, -69.5, -.5), (-95.5, -81, -.6), (-99.5, -93, -.6)], [2.0, 1.9, 1.7, 1.5, 1.2, 1.0, .8, 0.6], 0, ("desni-spodnji",)),
        "l-zg": ([(21, 2.5, 6.5), (29, 4, 7.2), (36.5, 7, 7.8), (43.5, 12.5, 7.8), (49.5, 20.5, 7), (54.5, 29.5, 6.2), (59, 38.5, 5.2), (61.5, 47.5, 2), (61.5, 57, -.4), (59.8, 66, -.6), (56.5, 75, -.6)], [3.8, 3.7, 3.4, 2.9, 2.6, 2.3, 2.0, 1.7, 1.4, 1.1, 0.7], -14.0, ("levi-zgornji",)),
        "l-an": ([(46.5, 16.2, 7.5), (54, 22, 6.2), (62.5, 26.5, 5), (70.5, 32.5, 2.8), (78, 38.5, -.2), (85, 42.5, -.6)], [2.3, 2.1, 1.9, 1.7, 1.3, 0.6], 0, ("levi-zgornji",)),
        "l-li": ([(34, 5.8, 7.6), (43, 8.6, 7.8), (52.5, 9.8, 7.2), (61, 9.8, 5.6), (69, 8.6, 2.4), (77, 6.6, -.3), (85, 4, -.6)], [2.7, 2.5, 2.4, 2.1, 1.8, 1.4, 0.6], 0, ("levi-zgornji",)),
        "l-sp": ([(30, -12.5, 3), (37, -16.5, 4), (44.5, -21.5, 5), (51.5, -28, 5.6), (57.5, -35.5, 4.6), (60.5, -45, 1.2), (61.5, -55, -.6)], [3.6, 3.5, 3.2, 2.8, 2.3, 1.8, 0.8], -12.0, ("levi-spodnji",)),
        "l-s6": ([(41.5, -19.2, 4.7), (50, -20, 6.4), (58.5, -15.8, 6.6), (66, -10.8, 5.4), (73, -8.2, 2.2), (81, -9, -.3), (88, -13, -.6), (93, -21, -.6), (95, -31, -.6)], [2.3, 2.1, 2.0, 1.8, 1.5, 1.3, 1.1, .9, .6], 0, ("levi-spodnji",))}
# pritoki od debla (ali prejšnjega pritoka) do začetka spremljevalke bronhija
P_ST = {"d1": [(-34, 7), (-39.5, 14), (-42.5, 22), (-43.2, 30), (-42.4, 36)], "d2": [(-43.2, 28), (-45.5, 35)], "d3": [(-42.2, 21), (-45.5, 25)], "d4": [(-36.5, 0), (-44, 4), (-50, 3.6)], "d5": [(-40.5, -9), (-49, -9)], "d6": [(-43, -13), (-46.5, -16)],
    "d8": [(-44.5, -14), (-48, -21)], "d9": [(-46.5, -18), (-50, -28), (-52, -37)], "d10": [(-45, -17), (-47.5, -25), (-50, -32)], "d7": [(-44.7, -14.5), (-42.5, -22), (-40, -28)],
    "l1": [(42.5, 40), (46.8, 39.6), (50, 41.5)], "l3": [(47, 36), (54, 38.5), (60, 40)], "l4": [(58, 13), (59.3, 18), (61.5, 21.6)], "l6": [(61.5, 1), (67, -4)], "l8": [(65.5, -8), (72, -22)], "l9": [(66.8, -11.5), (69.5, -22), (70.5, -34)], "l10": [(69.8, -27), (70.7, -35)], "l7": [(64, -6), (62, -16)]}
ODREZ = {"d6": 18, "d7": 14, "d9": 16, "l1": 13, "l3": 14, "l6": 16, "l7": 14, "l9": 16}
SPODAJ = {"d3", "d5", "d9", "l1", "l4", "l9"}  # arterija teče na spodnji (notranji) strani bronhija
_r = np.random.default_rng(21); ZNOTRAJ = None  # polje pljuč (prerez): bronhij ne gre čez kupolo prepone


class Drevo:
    """Vozlišča P, starš s, segment g; polmeri iz števila končičev; verige za gladke cevi."""

    def __init__(s): s.P, s.s, s.g, s.r0 = [], [], [], []

    def dodaj(s, p, st_, g="", r=0.0): s.P.append(np.asarray(p, float)); s.s.append(st_); s.g.append(g); s.r0.append(r); return len(s.P) - 1

    def verige(s, r_konec, eksp, r_naj=None):
        """Razreže drevo v verige (glavni otrok nadaljuje). Vrne [(pot, polmeri, množica segmentov)]."""
        n = len(s.P); P = np.array(s.P); otr = [[] for _ in range(n)]
        for i, p in enumerate(s.s):
            if p >= 0: otr[p].append(i)
        w = np.zeros(n); mn = [set() for _ in range(n)]
        for i in range(n - 1, -1, -1):
            if not otr[i]: w[i] = 1
            for j in otr[i]: w[i] += w[j]; mn[i] |= mn[j]
            if s.g[i]: mn[i].add(s.g[i])
        r = r_konec * w ** (1 / eksp); r = np.minimum(r, r_naj) if r_naj else r; r = np.where(np.array(s.r0) > 0, s.r0, r)
        for i in range(n):  # otrok ni debelejši od starša
            if s.s[i] >= 0 and s.r0[i] == 0: r[i] = min(r[i], r[s.s[i]])
        out = []; sk = [(i, None) for i in range(n) if s.s[i] < 0]
        while sk:
            i, od = sk.pop(); v = [i]
            while otr[v[-1]]:
                o = sorted(otr[v[-1]], key=lambda j: -w[j] - 1e3 * (r[j] if s.r0[j] else 0)); sk += [(j, v[-1]) for j in o[1:]]; v.append(o[0])
            out.append((od, v))
        return P, r, w, mn, out


def razdeli(D, st_, g, T, smer, dol, najm, ravno, kot=50, delez=.42, globina=0, naj=9):
    """Tawhai: oblak točk T razpolovi z ravnino skozi smer veje, vsaka polovica dobi vejo proti svojemu težišču."""
    if len(T) < najm or globina > naj: return
    p = D.P[st_]; c = T.mean(0); Q = T - c; smer = e(smer)
    if ravno: a_ = _r.normal(0, .34); n = np.array([-smer[1], smer[0], 0.0]); n = np.cos(a_) * n + np.sin(a_) * smer; delez, kot, dol = _r.uniform(.30, .58), _r.uniform(34, 62), dol * _r.uniform(.75, 1.25)
    else: Q_ = Q - np.outer(Q @ smer, smer); _, _, vt = np.linalg.svd(Q_[:: max(1, len(Q_) // 400)], full_matrices=False); n = vt[0]
    h = (T - p) @ n; h0 = np.median(h) * .65 + (_r.normal(0, .16) * h.std() if ravno else 0)
    for zn in (-1, 1):
        t = T[(h - h0) * zn > 0]
        if len(t) < najm * .45: continue
        cc = t.mean(0); d = cc - p; L = np.linalg.norm(d); u = e(d); co = u @ smer
        if co < (.12 if ravno else .05): continue
        if co < np.cos(np.radians(kot)): b = e(u - co * smer); u = np.cos(np.radians(kot)) * smer + np.sin(np.radians(kot)) * b
        q = p + u * max(dol * .5, L * (delez if len(t) > 5 * najm else .72))
        if np.linalg.norm(T - q, axis=1).min() > dol * .7: continue
        if ravno and ZNOTRAJ and (ZNOTRAJ(p + (q - p) * np.linspace(.3, 1, 5)[:, None]) > -1.2).any(): continue
        j = D.dodaj(q, st_, g); razdeli(D, j, g, t, .55 * u + .45 * smer if globina else u, dol, najm, ravno, kot, delez, globina + 1, naj)


def bronhiji(OB, br, seg, ravno, dol, najm):
    """OB: {reženj: točke}. Segmentni bronhij zraste iz ročne točke, nato deli svoje območje."""
    D = Drevo(); zac = {}
    for s, v in seg.items():
        pot = v[0]; r = v[1]
        if r == 0: continue
        pot = np.array([(*q, 0.0) for q in pot]) if ravno else N(*pot); cil = np.array((*v[2], 0.0)) if ravno else N(SEG[s][4])[0]; zac[s] = (pot, r, cil)
    for lo in OB:
        im = [s for s in zac if SEG[s][0] == lo]
        if not im: continue
        T = OB[lo]; A = np.stack([np.minimum(np.linalg.norm(T - zac[s][2], axis=1), np.linalg.norm(T - (zac[s][2] + zac[s][0][-1]) / 2, axis=1) * 1.15) for s in im], 1); k = A.argmin(1)
        for i, s in enumerate(im):
            pot, r, cil = zac[s]; j = -1; q, _ = krivulja(pot, r, 3.0)
            for i_, a in enumerate(q): j = D.dodaj(a, j, s, r * (1 - (.48 if ravno else .3) * i_ / max(1, len(q) - 1)))
            D.r0[j] = 0; razdeli(D, j, s, T[k == i], e(pot[-1] - pot[-2]), dol, najm, ravno)
    if ravno:  # nepravilen potek: vozlišča premakne zvezno polje (povezave ostanejo), ob ročnih deblih je premik 0
        P = np.array(D.P); w = st(5, 15, cKDTree(np.vstack([krivulja(np.array([(*q, 0.0) for q in v[0]]), 1.0, 2.0)[0] for v in [*br.values(), *seg.values()]])).query(P)[0])[:, None]; v = np.stack([(sum3(P, 15, 2, k) - .5) * 11 + (sum3(P, 6, 1, k + 5) - .5) * 3.2 for k in (11, 57)] + [np.zeros(len(P))], 1); k = 1.0; P2 = P + v * w; b = ZNOTRAJ(P2) > -1.6; P2[b] = P[b]; D.P = list(P2)
    return D


def polje_razdalje(poti, G, meja=40):
    """Razdalja do osi in polmer najbližje cevi za točke mreže."""
    A = np.vstack([p for p, r, *_ in poti]); R = np.concatenate([r for p, r, *_ in poti]); T = G.tocke(); d, j = cKDTree(A).query(T, workers=4, distance_upper_bound=meja); ok = np.isfinite(d); d = np.where(ok, d, meja); r = np.where(ok, R[np.minimum(j, len(R) - 1)], 0); return d.reshape(G.n).astype(np.float32), r.reshape(G.n).astype(np.float32)


def gladke(D, r_konec, eksp, r_naj=None, sig=2.2, korak=.8, konec=.45):
    """Verige → gladke poti; otroška veja se začne na zglajeni starševski."""
    P, r, w, mn, V = D.verige(r_konec, eksp, r_naj); mesto = {}; out = []
    for od, v in V:
        q = P[v].copy(); rr = r[v].copy()
        if od is not None: q = np.vstack([mesto[od], q]); rr = np.r_[min(rr[0], r[od] * .9), rr]; idx = [None] + v
        else: idx = v
        if len(q) < 2: continue
        s_ = np.r_[0, np.cumsum(np.linalg.norm(np.diff(q, axis=0), axis=1))]
        if s_[-1] < 1.0: continue
        m = max(4, int(s_[-1] / korak)); t = np.linspace(0, s_[-1], m); p = np.stack([np.interp(t, s_, q[:, c]) for c in range(3)], 1); a = p.copy(); si = min(sig / korak, m / 4)
        p = np.stack([g1(np.r_[2 * p[0, c] - p[1:9][::-1, c], p[:, c], 2 * p[-1, c] - p[-9:-1][::-1, c]] if m > 9 else p[:, c], si, mode="nearest") for c in range(3)], 1); p = p[8:-8] if m > 9 else p; p[0] = a[0]
        R = g1(np.interp(t, s_, rr), si, mode="nearest"); R *= 1 - (1 - konec) * st(.80, 1.0, t / s_[-1]) * (1 if od is not None or True else 0)
        for i, k in enumerate(idx):
            if k is not None: mesto[k] = p[min(m - 1, int(round(s_[i] / s_[-1] * (m - 1))))]
        g = [mn[k] for k in v]; out.append((p, R, np.searchsorted(s_, t, "right").clip(1, len(idx)) - 1, [mn[k] if k is not None else mn[v[0]] for k in idx]))
    return out


def najcenejse(G, cena, zacetki, cilji, oznake):
    """Drevo najcenejših poti od ciljev do najbližjega začetka."""
    M = MCP_Geometric(cena); ix = lambda p: tuple(np.clip(np.round((p - G.lo) / G.k).astype(int), 0, np.array(G.n) - 1)); M.find_costs([ix(z) for z in zacetki]); D = Drevo(); voz = {}
    for c, o in zip(cilji, oznake):
        try: pot = M.traceback(ix(c))
        except ValueError: continue
        j = -1
        for p in pot:
            if p in voz: j = voz[p]
            else: j = voz[p] = D.dodaj(G.lo + G.k * np.array(p), j)
        D.g[j] = o
    return D


def razredci(D, k=2):
    """Drevo iz slikovnih točk → vsako k-to vozlišče (razvejišča in konci ostanejo)."""
    n = len(D.P); otr = np.zeros(n, int)
    for p in D.s:
        if p >= 0: otr[p] += 1
    E = Drevo(); nov = {}; glob = np.zeros(n, int)
    for i in range(n):  # starš je vedno pred otrokom
        p = D.s[i]
        if p < 0: nov[i] = E.dodaj(D.P[i], -1, D.g[i]); continue
        glob[i] = glob[p] + 1
        if otr[i] != 1 or glob[i] % k == 0 or D.g[i]: nov[i] = E.dodaj(D.P[i], nov[p], D.g[i])
        else: nov[i] = nov[p]
    return E


def konci(D):
    n = len(D.P); o = np.zeros(n, bool)
    for p in D.s:
        if p >= 0: o[p] = True
    return [i for i in range(n) if not o[i]]


def redci(P, d, r):
    """Naključen izbor točk z medsebojno razdaljo vsaj d."""
    P = P[r.permutation(len(P))]; T = cKDTree(P); ok = np.ones(len(P), bool)
    for i in range(len(P)):
        if ok[i]:
            for j in T.query_ball_point(P[i], d):
                if j > i: ok[j] = False
    return P[ok]


def rocna(S, ravno):
    out = {}
    for k, v in S.items(): p = np.array([(*q, 0.0)[:3] for q in v[0]]) if ravno else N(*v[0]); out[k] = krivulja(p, v[1], .8)
    return out


def spremljevalka(bg, ravno, f=.86, odrez=9.0):
    f = .66 if ravno else f
    """Arterije ob bronhijih: vsaka veriga je vzporedno zamaknjena; otroška veja se začne na starševski arteriji. bg: verige bronhijev od debla navzven."""
    out = []; prve = []; zac = {}
    for p, r, i, g in bg:
        t = e(np.gradient(p, axis=0)); ra = np.maximum(r * f, .24)
        n = np.c_[-t[:, 1], t[:, 0], 0 * t[:, 0]] if ravno else e(np.cross(t, np.array([.25, .1, 1.0])) + 1e-6)
        n = n * np.sign((n * np.array([.35, 1.0, 0 if ravno else -.4]) * [np.sign(p[0, 0]), 1, 1]).sum(1).mean() or 1); s_ = next(iter(g[-1])); n = -n if ravno and s_ in SPODAJ else n; k0 = int(min(ODREZ.get(s_, odrez) / .8, len(p) * .6)); prva_ = ravno and s_ in P_ST and not any(o[4] == s_ for o in out); n = -n if prva_ and np.linalg.norm((p[k0] - n[k0] * 3)[:2] - P_ST[s_][-1]) < np.linalg.norm((p[k0] + n[k0] * 3)[:2] - P_ST[s_][-1]) else n; q = p + n * (r + ra + (.35 if ravno else .5))[:, None]; k = min(len(q) - 1, max(3, int(5 / .8)))
        isti = [o for o in out if not ravno or o[4] == s_]
        if isti:
            d = [np.linalg.norm(o[0] - p[0], axis=1) for o in isti]; j = min(range(len(isti)), key=lambda x: d[x].min()); m = d[j].argmin(); s0 = isti[j][0][m]
            if d[j][m] < 14: w = st(0, 1, np.linspace(0, 1, k))[:, None]; a = s0 + (q[k] - s0) * np.linspace(0, 1, k)[:, None]; q[:k] = a * (1 - w) + q[:k] * w; ra = np.minimum(ra, isti[j][1][m] * .95)
            else: prve.append(len(out))
        else:
            prve.append(len(out))
            if ravno: k = int(min(ODREZ.get(s_, odrez) / .8, len(q) * .6)); q, ra, i = q[k:], ra[k:], i[k:]
        out.append((q, ra * (1 - .38 * st(9, 0, np.arange(len(q)) * .8)), i, g, s_))
    return [o[:4] for o in out], prve

def razrast(V, r, S, R_):
    """Venule prereza: kratki ravni štrclji odpadejo, vsak konec se dva- do trikrat ukrivljeno razcepi in izgine v tkivu."""
    out = []
    zas = lambda: np.vstack([x[0][:, :2] for x in V if dol(x[0]) >= 6.5] + [x[0][:, :2] for x in out]); stebla = np.vstack([p[:, :2] for p, _ in R_])
    dol = lambda p: np.linalg.norm(np.diff(p, axis=0), axis=1).sum()
    def veja(p0, t, r0, g, ime, n):
        for zn in r.permutation([-1, 1]):
            a = zn * r.uniform(.30, .62); L = r.uniform(5.0, 8.5) * (.78 ** (2 - n)); kr = zn * r.uniform(-.75, .2); s = np.linspace(0, 1, 9); fi = np.arctan2(t[1], t[0]) + a + kr * s; q = p0 + np.c_[np.cumsum(np.cos(fi)), np.cumsum(np.sin(fi)), 0 * s] * L / 9; q[0] = p0
            if (S(q * [1, 1, 0]) > -1.8).any() or cKDTree(np.vstack([zas(), stebla])).query(q[4:, :2])[0].min() < 1.9: continue
            R = r0 * np.linspace(1, .72 if n else .35, 9); out.append((q, R, np.zeros(9, int), [g], ime))
            if n: veja(q[-1], q[-1] - q[-3], R[-1] * .92, g, ime, n - 1)
    for p, R, i, g, ime in V:
        if dol(p) < 6.5 and R.max() < 1: continue
        R = np.maximum(R, .40 * np.ones(len(R)) * np.minimum(1, R.max() / .40)); out.append((p, R, i, g, ime)); veja(p[-1], p[-1] - p[-5], min(R[-1], .42) * .95, g[-1], ime, 1 if dol(p) < 12 else 2)
    return out


def globine(poti, br, zile=(), stebla=()):
    """Prerez: žila leži na rezni ploskvi, do tretjine pogreznjena; čez bronhij in čez drugo žilo teče zvezno spredaj, konec se potopi v tkivo."""
    def tocke(S): return np.vstack([p for p, *_ in S]), np.concatenate([x[1] for x in S])
    A, R = tocke(br); T = cKDTree(A); Z = tocke(zile) if zile else None; Tz = cKDTree(Z[0][:, :2]) if zile else None; izh = [x for x in stebla]
    for p, r, *x in poti:
        d, j = T.query(p * [1, 1, 0], k=20); w = np.clip((R[j] + r[:, None] - d) / np.minimum(2 * r[:, None], R[j] + r[:, None]), 0, 1).max(1); z = -.35 * r + st(0, .75, w) * (1.25 * r + .35)
        s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; z = z - .55 * r * st(s[-1] - 4.0, s[-1], s) * (s[-1] > 6)
        zm = np.full(len(z), -99.0)
        if zile:
            for c in range(12): d_, j_ = Tz.query(p[:, :2], k=c + 1); d_, j_ = (d_, j_) if c == 0 else (d_[:, -1], j_[:, -1]); v = Z[1][j_] + r + .25; zm = np.maximum(zm, np.where(d_ < v, Z[0][j_, 2] + np.sqrt(np.maximum(v * v - d_ * d_, 0)), -99))
            z = np.maximum(z, zm)
        n = 5 if len(z) > 12 else 3; z = g1(maximum_filter1d(z, n), 1.8 if len(z) > 8 else .5, mode="nearest"); z = np.maximum(z, zm - .1); q = p.copy(); q[:, 2] = z
        if izh: B = np.vstack([k[0] for k in izh]); e_ = np.linalg.norm(B[:, :2] - p[0, :2], axis=1); k = e_.argmin(); u = st(0, 3.5, s); q[:, 2] = (B[k, 2] * (1 - u) + z * u) if e_[k] < 2.5 else z; q[:, 2] = np.where(s > .8, np.maximum(q[:, 2], zm - .1), q[:, 2])
        izh.append((q, r)); yield (q, r, *x)


def main(m):
    f = np.load(f"{m}/reznji.npz"); U_ = {k: f[k] for k in ("U-desni", "U-levi")}; f = {k: f[k] for k in REZNJI}; r = np.random.default_rng(5); izh = {}
    for ravno in (False, True):
        G = Mreza((-136, -164, 0), (134, 130, 0), 1.0) if ravno else Mreza((-136, -164, -80), (134, 130, 112), 2.0); T = G.tocke().astype(float); L = np.stack([GL.vz(f[k], T) for k in REZNJI], 1); rez = np.where(L.min(1) < 0, L.argmin(1), -1); glob = -L.min(1); OB = {k: T[(rez == i) & (glob > (2.2 if ravno else 5))][:: 1 if ravno else 3] for i, k in enumerate(REZNJI)}
        global ZNOTRAJ; ZNOTRAJ = lambda q_: np.min([GL.vz(f[k], q_) for k in REZNJI], 0)
        if ravno:  # v odprtini prerezanih arterij ne raste nobena vejica
            OD_ = [krivulja(np.array(v[0], float)[:, :2] @ np.eye(2, 3), 1.0, .8)[0][:int((abs(v[2]) + 4) / .8)] for v in P_AR.values()]; To_ = cKDTree(np.vstack(OD_)); RE_ = ZNOTRAJ; ZNOTRAJ = lambda q_: np.maximum(RE_(q_), 7.0 - To_.query(q_ * [1, 1, 0])[0])
        def v_tkivu(x):  # cevi celote ostanejo nad prepono vsaj 1,2 mm pod poprsnico
            if len(set().union(*x[3])) > 1: return x
            z_ = 20 if x[1][0] > 1.8 else 0; sl = z_ + np.flatnonzero(((np.minimum(*[GL.vz(U_[k], x[0]) for k in U_]) > -(x[1] + 1.2)) & (x[0][:, 1] < -30) & (korenina(x[0]) < .2))[z_:]); n_ = sl[0] if len(sl) else len(x[0]); return x if n_ == len(x[0]) else (x[0][:n_], x[1][:n_] * np.linspace(1, .6, n_), *x[2:]) if n_ > 6 else None
        B = bronhiji(OB, P_BR if ravno else C_BR, P_SEG if ravno else C_SEG, ravno, 4.7 if ravno else 13.0, 17 if ravno else 330); bg = gladke(B, (.25 if ravno else 1.05), 2.1 if ravno else 2.5, 3.4, sig=1.9 if ravno else 3.0); br = rocna(P_BR if ravno else C_BR, ravno); vse = [(p, q) for p, q in br.values()] + [(p, q) for p, q, *_ in bg]; d, rb = polje_razdalje(vse, G); dv_, rv_ = polje_razdalje([x for x in vse if x[1].max() > 1.0], G) if ravno else (d, rb)
        if not ravno:
            q_ = [x for x in map(v_tkivu, bg) if x]; bg = []; Z_ = [p for p, r_ in br.values()]
            while True:  # otroci odrezanih vej odpadejo
                T_ = cKDTree(np.vstack(Z_)); n_ = [x for x in q_ if T_.query(x[0][:6])[0].min() < 2.5]
                if not n_: break
                bg += n_; Z_ += [x[0] for x in n_]; q_ = [x for x in q_ if not any(x is y for y in n_)]
        Kor = korenina(T).reshape(G.n); Lm = L.min(1).reshape(G.n); rezi = rez.reshape(G.n); kon = konci(B); Kp = np.array([B.P[i] for i in kon]); Kg = [B.g[i] for i in kon]
        def v_reznju(x):
            q_ = np.stack([GL.vz(f[k], x[0]) for k in REZNJI], 1); a_ = np.where((q_.min(1) < .3) & (korenina(x[0]) < .3), q_.argmin(1), -1); u_ = a_[a_ >= 0]
            if not len(u_) or (u_ == u_[0]).all() or (not ravno and len(set().union(*x[3])) > 1): return x
            n_ = int(np.flatnonzero((a_ >= 0) & (a_ != u_[0]))[0]) - 3; return (x[0][:n_], x[1][:n_] * np.linspace(1, .4, n_), *x[2:]) if n_ > 6 else None  # veja se konča v svojem režnju
        def zile(kor, zdr, vrsta):
            out = []; R = {} if ravno else rocna(kor, ravno)
            if ravno: R = {k: (krivulja(np.array(v[0], float), 1.0, .8)[0], krivulja(np.array([(*q[:2], 0) for q in v[0]], float), v[1], .8)[1]) for k, v in kor.items()}; R = {k: (p_, np.interp(np.linspace(0, 1, len(p_)), np.linspace(0, 1, len(r_)), r_)) for k, (p_, r_) in R.items()}
            for ime, v in kor.items():
                if not ravno and ime == "deblo": continue
                st_ = "desni" if ime.startswith("d") and ime != "deblo" else "levi"; dov = v[3] if ravno else (("desni-zgornji", "desni-srednji") if ime == "d-zg" else ("desni-spodnji",) if ime == "d-sp" else ("levi-zgornji",) if ime == "l-zg" else ("levi-spodnji",) if ime == "l-sp" else tuple(x for x in REZNJI if x.startswith(st_)))
                me = np.isin(rezi, [REZNJI.index(x) for x in dov]); u = np.maximum(d - rb, 0)
                per = (14 if ravno else 40 * (1 - Kor)) * np.exp(-((np.maximum(-Lm, 0) / (5 if ravno else 8)) ** 2))
                if vrsta == "a":
                    sp, prve = spremljevalka([x for x in bg if SEG[next(iter(x[3][-1]))][0] in dov], ravno); vst = [sp[i_] for i_ in prve]
                    off = rb * .75 + (1.6 if ravno else 1.8); cena = 1 + 5 * np.clip((d - rb - off) / 9, 0, 1) + np.where(d < rb + .8, 9, 0) * np.clip(rb / 1.2, .35, 4.5); sel = [i for i, g in enumerate(Kg) if SEG[g][0] in dov]; cil = np.array([x[0][3] for x in vst]); ozn = [next(iter(x[3][-1])) for x in vst]; rv = {o: x[1][3] for o, x in zip(ozn, vst)}
                else:
                    u_ = np.maximum(dv_ - rv_, 0) if ravno else u; cena = 1 + (5 if ravno else 9) * np.exp(-((u_ / 6) ** 2)) + np.where(d < rb + .8, np.clip(rb * 2.5, 0, 8), 0) + per; kand = T[(me.ravel()) & (u.ravel() > (2.2 if ravno else 5)) & (glob > (4 if ravno else 9)) & (Kor.ravel() < .15)]; 
                    if ravno: ist = [k_ for k_ in kor if set(kor[k_][3]) & set(dov)]; bl = np.stack([cKDTree(R[k_][0][len(R[k_][0]) * 2 // 5:, :2]).query(kand[:, :2])[0] for k_ in ist], 1); kand = kand[(bl.argmin(1) == ist.index(ime)) & (bl.min(1) > 6.5)]
                    if ravno: q_ = np.vstack([p_[:int((abs(P_AR[k_][2]) + 5) / .8)] for k_, (p_, r_) in Ra.items()]); kand = kand[cKDTree(q_[:, :2]).query(kand[:, :2])[0] > 8.5]  # v odprtino arterije ne sega nobena vena
                    cil = redci(kand, 8.0 if ravno else 24, r); _, j = cKDTree(Kp).query(cil); ozn = [Kg[i] for i in j]
                    if len(zdr): da, ra = zdr; cena = cena + (9 if ravno else 14) * np.exp(-((np.maximum(da - ra, 0) / 2.2) ** 2))
                if ravno and vrsta == "v":  # vene se izognejo odprtinama arterij v ravnini reza
                    for k_, (p_, r_) in Ra.items(): l_ = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p_, axis=0), axis=1))]; q_ = l_ < abs(P_AR[k_][2]) + 6; cena = cena + 400 * (cKDTree(p_[q_][:, :2]).query(T[:, :2])[0].reshape(G.n) < r_[0] + 2.5)
                cena = np.where(me, cena, np.where(Lm < 0, cena + 25, cena + 60)) + (np.where(~me | (-Lm < 2.6), 900, 0) * (1 - Kor) if ravno else 0); cena = cena * (.88 + .24 * sum3(T, 9, 2, 7 + 50 * (vrsta == "v")) if not ravno else .55 + .9 * sum3(T, 11, 2, 57)).reshape(G.n); kr = R[ime][0][-1]; se = np.r_[0, np.cumsum(np.linalg.norm(np.diff(R[ime][0], axis=0), axis=1))] if ravno else None; zc = [q_ * [1, 1, 0] for q_ in R[ime][0][se > se[-1] * .5][::3]] if ravno else list(R[ime][0][-52::4]) if vrsta == 'a' and ime == 'leva' else [kr]
                if ravno and vrsta == "a":
                    odr_ = set()
                    for o in P_ST:
                        x = [x for x in vst if o in x[3][-1]]
                        if not x or SEG[o][0] not in dov: continue
                        c0 = x[0]; z0 = np.array([(*q_, 0.0) for q_ in P_ST[o]]); z0 = z0[:-1] if len(z0) > 1 and (c0[0][2] - z0[-1]) @ e(c0[0][6] - c0[0][2]) < 1.2 else z0; odr_.add(id(c0[0])); q_ = np.vstack([q[0] for q in list(R.values()) + out]) * [1, 1, 0]; z0[0] = q_[np.linalg.norm(q_ - z0[0], axis=1).argmin()]; p_ = np.vstack([z0, c0[0][[2, 6]]]); p_, r_ = krivulja(p_, np.r_[np.linspace(1.25, 1.05, len(z0)) * c0[1][2], c0[1][[2, 6]]], .8); out.append((p_, r_, np.zeros(len(p_), int), [{o}], ime))
                    out += [(*((x[0][2:], x[1][2:], x[2][2:], x[3]) if id(x[0]) in odr_ else x), ime) for x in sp]; continue  # začetek spremljevalke se nadaljuje v pritok, ne ostane štrcelj
                D = razredci(najcenejse(G, cena, zc, cil, ozn), 3 if ravno else 2); rk = {"a": .50, "v": .42}[vrsta] if ravno else {"a": .72, "v": .78}[vrsta]
                if vrsta == "a":
                    for i in range(len(D.g)):
                        if D.g[i]: D.r0[i] = rv[D.g[i]]
                    rk = 1.9
                q = gladke(D, rk, 2.5, 1.0 if ravno else float(R[ime][1][-1]), sig=3.2, konec=.22 if ravno else .45); out += [(*x, ime) for x in q] + ([(*x, ime) for x in sp] if vrsta == 'a' else [])
            if ravno and vrsta == "v":  # zvezno polje premika: vene niso ravne, razvejišča ostanejo skupaj
                db_ = [(p_, r_) for p_, r_ in vse if r_.max() > 1.0]; Tb_ = cKDTree(np.vstack([p_ for p_, _ in db_])); Rb_ = np.concatenate([r_ for _, r_ in db_]); St = cKDTree(np.vstack([p_[:, :2] for p_, _ in R.values()])); n_ = []
                for p_, *x in out: w_ = st(1, 7, St.query(p_[:, :2])[0])[:, None]; P0_ = p_ * [1, 1, 0]; n_.append((p_ + w_ * np.stack([(sum3(P0_, 13, 1, k_) - .5) * 9 + (sum3(P0_, 5.5, 1, k_ + 7) - .5) * 2.6 for k_ in (23, 71)] + [np.zeros(len(p_))], 1), *x))
                out = razrast(n_, r, lambda q_: np.maximum(ZNOTRAJ(q_), Rb_[Tb_.query(q_)[1]] - Tb_.query(q_)[0] - .9), list(R.values()))
            out = [x for x in map(v_reznju, out) if x]; out = out if ravno else [x for x in map(v_tkivu, out) if x]; ok_ = []; cak = out; db_ = [(p_, q_) for p_, q_ in R.values()]
            while cak:  # ostanejo samo cevi, povezane z deblom
                Z_ = db_ + ok_; T_ = cKDTree(np.vstack([z[0] for z in Z_])); R_ = np.concatenate([z[1] for z in Z_]); bl_ = [bool((lambda d_, j_: (d_ < R_[j_] + x[1][:7] * .5 + .3).any())(*T_.query(x[0][:7]))) for x in cak]
                if not any(bl_): break
                ok_ += [x for x, b_ in zip(cak, bl_) if b_]; cak = [x for x, b_ in zip(cak, bl_) if not b_]
            if cak: print("nepovezanih odstranjenih:", vrsta, len(cak))
            out = ok_
            return R, out
        Ra, A = zile(P_AR if ravno else C_AR, (), "a"); va = [(p, q) for p, q in Ra.values()] + [(p, q) for p, q, *_ in A]; za = polje_razdalje(va, G); Rv, V = zile(P_VE if ravno else C_VE, za, "v")
        if ravno: A = list(globine(sorted(A, key=lambda x: -x[1].max()), vse, (), list(Ra.values()))); Rv, V = vene.uredi(Rv, V, P_VE, vse, [(p, q) for p, q in Ra.values()] + A); V = list(globine(sorted(V, key=lambda x: -x[1].max()), vse, [(p, q) for p, q in Ra.values()] + A, list(Rv.values())))
        izh["p" if ravno else "c"] = dict(br=br, bg=bg, Ra=Ra, A=A, Rv=Rv, V=V); print("prerez" if ravno else "celota", "bronhijev", len(bg), "arterij", len(A), "ven", len(V), "končičev", len(kon))
    pickle.dump(izh, open(f"{m}/drevo.pkl", "wb")); return izh


def slika(izh, m, k=.3):
    """Hiter predogled: prerez (levo) in celota (desno) kot risba cevi."""
    from PIL import Image, ImageDraw
    f = np.load(f"{m}/reznji.npz"); ims = []
    for zn in "pc":
        W, H = int(270 / k), int(300 / k); G = Mreza((-136, -156, 0), (134, 144, 0), 1.0); L = np.stack([GL.vz(f[q], G.tocke()) for q in REZNJI], 1).min(1).reshape(G.n[:2]); I = Image.fromarray(np.rot90(np.where(L[..., None] < 0, (222, 160, 150), (12, 12, 14)).astype(np.uint8))).resize((W, H)); dr = ImageDraw.Draw(I); X = izh[zn]; S = []
        for ba, sez in (((240, 225, 200), list(X["br"].values()) + X["bg"]), ((60, 90, 190), list(X["Ra"].values()) + X["A"]), ((190, 40, 40), list(X["Rv"].values()) + X["V"])):
            for x in sez:
                for i in range(len(x[0]) - 1): S.append((x[0][i, 2] + (0.0 if zn == "c" else 0), x[0][i], x[0][i + 1], x[1][i], ba))
        for _, a, b, r, ba in sorted(S, key=lambda q: q[0]):
            pa, pb = [((q[0] + 136) / k, (144 - q[1]) / k) for q in (a, b)]; w = max(1, 2 * r / k); dr.line([pa, pb], fill=ba, width=int(round(w)))
            if w > 5: dr.ellipse([pb[0] - w / 2, pb[1] - w / 2, pb[0] + w / 2, pb[1] + w / 2], fill=ba)
        ims.append(np.array(I))
    Image.fromarray(np.hstack(ims)).save(f"{m}/drevo.png")


if __name__ == "__main__": slika(main(sys.argv[1]), sys.argv[1])
