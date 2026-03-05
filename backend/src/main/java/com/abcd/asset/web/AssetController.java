package com.abcd.asset.web;

import com.abcd.asset.domain.Asset;
import com.abcd.asset.domain.AssetStatus;
import com.abcd.asset.repository.AssetRepository;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/assets")
@CrossOrigin(origins = "*")
public class AssetController {

    private final AssetRepository assetRepository;

    public AssetController(AssetRepository assetRepository) {
        this.assetRepository = assetRepository;
    }

    @GetMapping
    public List<Asset> findAll() {
        return assetRepository.findAll();
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Asset create(@RequestBody Map<String, String> body) {
        String name = body.getOrDefault("name", "").trim();
        if (name.isBlank()) {
            throw new IllegalArgumentException("name is required");
        }
        return assetRepository.save(new Asset(name, AssetStatus.AVAILABLE));
    }

    @PatchMapping("/{id}/checkout")
    public Asset checkout(@PathVariable Long id) {
        Asset asset = assetRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("asset not found"));
        asset.setStatus(AssetStatus.CHECKED_OUT);
        return assetRepository.save(asset);
    }

    @PatchMapping("/{id}/return")
    public Asset returnAsset(@PathVariable Long id) {
        Asset asset = assetRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("asset not found"));
        asset.setStatus(AssetStatus.AVAILABLE);
        return assetRepository.save(asset);
    }
}
