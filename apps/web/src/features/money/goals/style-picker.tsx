"use client";

import { CATEGORY_COLORS, CATEGORY_ICONS, type CategoryColor } from "@lifeos/shared";
import { Smile } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { Button } from "@/components/ui/button";
import {
  categoryColorClasses,
  categoryIcons,
  isIconKey,
} from "@/features/money/categories/category-style";
import { EmojiPicker } from "@/features/money/categories/emoji-picker";
import { cn } from "@/lib/utils";

const choice =
  "flex items-center justify-center rounded-xl border-2 border-border transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary";
const selected = "border-primary bg-primary/10 text-primary";

/** Icon (a key or an emoji) and color, the same choices categories offer. */
export function StylePicker({
  icon,
  color,
  onIconChange,
  onColorChange,
}: {
  icon: string;
  color: CategoryColor;
  onIconChange: (icon: string) => void;
  onColorChange: (color: CategoryColor) => void;
}) {
  const t = useTranslations("Money.categories");
  const [pickerOpen, setPickerOpen] = useState(false);

  return (
    <>
      <fieldset className="grid gap-3">
        <legend className="mb-2 text-sm font-bold">{t("icon")}</legend>
        <div className="grid grid-cols-6 gap-2">
          {CATEGORY_ICONS.map((value) => {
            const Icon = categoryIcons[value];
            return (
              <button
                key={value}
                type="button"
                aria-pressed={icon === value}
                onClick={() => onIconChange(value)}
                className={cn(choice, "aspect-square", icon === value && selected)}
              >
                <Icon aria-hidden className="size-5" />
                <span className="sr-only">{t(`icons.${value}`)}</span>
              </button>
            );
          })}
        </div>

        <p className="text-sm font-bold text-muted-foreground">{t("emojiTitle")}</p>
        <Button
          type="button"
          variant="outline"
          aria-expanded={pickerOpen}
          onClick={() => setPickerOpen((open) => !open)}
          className="justify-start"
        >
          {isIconKey(icon) ? (
            <Smile aria-hidden />
          ) : (
            <span aria-hidden className="text-xl leading-none">
              {icon}
            </span>
          )}
          {isIconKey(icon) ? t("emojiChoose") : t("emojiChange")}
        </Button>
        {pickerOpen && (
          <EmojiPicker
            onSelect={(emoji) => {
              onIconChange(emoji);
              setPickerOpen(false);
            }}
          />
        )}
      </fieldset>

      <fieldset className="grid gap-2">
        <legend className="mb-2 text-sm font-bold">{t("color")}</legend>
        <div className="flex flex-wrap gap-3">
          {CATEGORY_COLORS.map((value) => (
            <button
              key={value}
              type="button"
              aria-pressed={color === value}
              onClick={() => onColorChange(value)}
              className={cn(
                choice,
                "size-9 rounded-full",
                color === value && "ring-2 ring-primary ring-offset-2 ring-offset-background",
              )}
            >
              <span className={cn("size-6 rounded-full", categoryColorClasses[value].swatch)} />
              <span className="sr-only">{t(`colors.${value}`)}</span>
            </button>
          ))}
        </div>
      </fieldset>
    </>
  );
}
