package ru.hack337.aeronauticsbundledru.mixin;

import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.ModifyVariable;

import ru.hack337.aeronauticsbundledru.TranslationHelper;

@Mixin(targets = "net.createmod.ponder.foundation.PonderScene", remap = false)
public abstract class PonderSceneMixin {

	@ModifyVariable(
		method = "registerText(Ljava/lang/String;)Ljava/util/function/Supplier;",
		at = @At("HEAD"),
		argsOnly = true,
		ordinal = 0,
		remap = false
	)
	private String aeronauticsBundledRu$translateRegisteredText(String defaultText) {
		return TranslationHelper.translate(defaultText);
	}

	@ModifyVariable(
		method = "registerText(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/function/Supplier;",
		at = @At("HEAD"),
		argsOnly = true,
		ordinal = 0,
		remap = false
	)
	private String aeronauticsBundledRu$translateRegisteredTextWithParams(String defaultText) {
		return TranslationHelper.translate(defaultText);
	}
}
