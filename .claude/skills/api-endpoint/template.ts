// Template resource for the `api-endpoint` skill.
// Replace `Resource` with your entity name.
import { Router } from "express";
import { asyncHandler } from "../middleware/asyncHandler";
import { createResourceSchema } from "@shared/validators";
import * as resourceService from "../services/resource.service";

export const resourceRouter = Router();

resourceRouter.post(
  "/",
  asyncHandler(async (req, res) => {
    const input = createResourceSchema.parse(req.body);
    const created = await resourceService.create(req.user.id, input);
    res.status(201).json(created);
  }),
);
