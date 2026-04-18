package ru.hack337.aeronauticsbundledru.mixin;

import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.ModifyVariable;

import ru.hack337.aeronauticsbundledru.TranslationHelper;

@Mixin(targets = "net.createmod.ponder.foundation.PonderSceneBuilder", remap = false)
public abstract class PonderSceneBuilderMixin {

	@ModifyVariable(
		method = "title(Ljava/lang/String;Ljava/lang/String;)V",
		at = @At("HEAD"),
		argsOnly = true,
		ordinal = 1,
		remap = false
	)
	private String aeronauticsBundledRu$translateSceneTitle(String title) {
		return TranslationHelper.translate(title);
	}
}
