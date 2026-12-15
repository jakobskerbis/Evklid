// Sistemski zavihki z risbami iz public/folio/stamps.svg in enakim vrstnim redom
// kot spletna aplikacija na telefonu (public/index.html #tabbar): Učna pot, Uči se (Učbenik,
// Laboratorij, 3D svet), Inštruktor, nato Skeniraj na mestu spletnih Tekmovanj ali NPZ/mature (ju aplikacija
// brez povezave nima), Jaz.
import React from "react";
import { NativeTabs } from "expo-router/native-tabs";
import { t, useLanguage } from "@/lib/i18n";
import { useTheme } from "@/lib/theme";

export default function TabLayout() {
  useLanguage();
  const th = useTheme();
  return (
    <NativeTabs tintColor={th.accent}>
      <NativeTabs.Trigger name="index">
        <NativeTabs.Trigger.Icon src={require("../../../assets/folio/map.png")} renderingMode="original" />
        <NativeTabs.Trigger.Label>{t("nav.path")}</NativeTabs.Trigger.Label>
      </NativeTabs.Trigger>
      <NativeTabs.Trigger name="textbook">
        <NativeTabs.Trigger.Icon src={require("../../../assets/folio/book.png")} renderingMode="original" />
        <NativeTabs.Trigger.Label>{t("nav.learn")}</NativeTabs.Trigger.Label>
      </NativeTabs.Trigger>
      <NativeTabs.Trigger name="tutor">
        <NativeTabs.Trigger.Icon src={require("../../../assets/folio/tutor.png")} renderingMode="original" />
        <NativeTabs.Trigger.Label>{t("nav.chat")}</NativeTabs.Trigger.Label>
      </NativeTabs.Trigger>
      <NativeTabs.Trigger name="scan">
        <NativeTabs.Trigger.Icon src={require("../../../assets/folio/camera.png")} renderingMode="original" />
        <NativeTabs.Trigger.Label>{t("mob.scan")}</NativeTabs.Trigger.Label>
      </NativeTabs.Trigger>
      <NativeTabs.Trigger name="me">
        <NativeTabs.Trigger.Icon src={require("../../../assets/folio/profile.png")} renderingMode="original" />
        <NativeTabs.Trigger.Label>{t("nav.me")}</NativeTabs.Trigger.Label>
      </NativeTabs.Trigger>
    </NativeTabs>
  );
}
