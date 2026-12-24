; program start section
  ; the globals start at zero, whatever the BIOS left in RAM
  mov CR, 34074
  mov DR, 1
  mov SR, 0
  sets
  call __global_scope_initialization
  call __function_main
  push R0
  call __function_v32_main_exit
  hlt

; location of global variables
  %ifndef global_bas_tmp_top
  %define global_bas_tmp_top 1
  %endif
  %ifndef global_gT_s_s0
  %define global_gT_s_s0 2
  %endif
  %ifndef global_gX_s_s0
  %define global_gX_s_s0 3
  %endif
  %ifndef global_gY_s_s0
  %define global_gY_s_s0 4
  %endif
  %ifndef global_gPOINTVAL_i_s0
  %define global_gPOINTVAL_i_s0 5
  %endif
  %ifndef global_gLOOKX_i_s0
  %define global_gLOOKX_i_s0 6
  %endif
  %ifndef global_gLOOKY_i_s0
  %define global_gLOOKY_i_s0 7
  %endif
  %ifndef global_gDIRECTION_i_s0
  %define global_gDIRECTION_i_s0 8
  %endif
  %ifndef global_gONSCREEN_i_s0
  %define global_gONSCREEN_i_s0 9
  %endif
  %ifndef global_gIMPACT_i_s0
  %define global_gIMPACT_i_s0 10
  %endif
  %ifndef global_gSHOTINSUN_i_s0
  %define global_gSHOTINSUN_i_s0 11
  %endif
  %ifndef global_gNEEDERASE_i_s0
  %define global_gNEEDERASE_i_s0 12
  %endif
  %ifndef global_gROT_i_s0
  %define global_gROT_i_s0 13
  %endif
  %ifndef global_gOLDROT_i_s0
  %define global_gOLDROT_i_s0 14
  %endif
  %ifndef global_gSTARTXPOS_i_s0
  %define global_gSTARTXPOS_i_s0 15
  %endif
  %ifndef global_gSTARTYPOS_i_s0
  %define global_gSTARTYPOS_i_s0 16
  %endif
  %ifndef global_gINITXVEL_s_s0
  %define global_gINITXVEL_s_s0 17
  %endif
  %ifndef global_gINITYVEL_s_s0
  %define global_gINITYVEL_s_s0 18
  %endif
  %ifndef global_gOLDX_s_s0
  %define global_gOLDX_s_s0 19
  %endif
  %ifndef global_gOLDY_s_s0
  %define global_gOLDY_s_s0 20
  %endif
  %ifndef global_gWIND_i_s0
  %define global_gWIND_i_s0 21
  %endif
  %ifndef global_gGRAVITY_s_s0
  %define global_gGRAVITY_s_s0 22
  %endif
  %ifndef global_gSCRWIDTH_i_s0
  %define global_gSCRWIDTH_i_s0 23
  %endif
  %ifndef global_gSCRHEIGHT_i_s0
  %define global_gSCRHEIGHT_i_s0 24
  %endif
  %ifndef global_gSUNHT_i_s0
  %define global_gSUNHT_i_s0 25
  %endif
  %ifndef global_gSUNHIT_i_s0
  %define global_gSUNHIT_i_s0 26
  %endif
  %ifndef global_gRST_s_s0
  %define global_gRST_s_s0 27
  %endif
  %ifndef global_gRSNEXT_s_s0
  %define global_gRSNEXT_s_s0 28
  %endif
  %ifndef global_gRSNOW_s_s0
  %define global_gRSNOW_s_s0 29
  %endif
  %ifndef global_gRESTSCALE_s_s0
  %define global_gRESTSCALE_s_s0 30
  %endif
  %ifndef global_gDBX_s_s0
  %define global_gDBX_s_s0 31
  %endif
  %ifndef global_gDBY_s_s0
  %define global_gDBY_s_s0 32
  %endif
  %ifndef global_gDBROT_i_s0
  %define global_gDBROT_i_s0 33
  %endif
  %ifndef global_gDBDRAW_i_s0
  %define global_gDBDRAW_i_s0 34
  %endif
  %ifndef global_gTRUE_i_s0
  %define global_gTRUE_i_s0 35
  %endif
  %ifndef global_gFALSE_i_s0
  %define global_gFALSE_i_s0 36
  %endif
  %ifndef global_gBACKATTR_i_s0
  %define global_gBACKATTR_i_s0 37
  %endif
  %ifndef global_gOBJECTCOLOR_i_s0
  %define global_gOBJECTCOLOR_i_s0 38
  %endif
  %ifndef global_gWINDOWCOLOR_i_s0
  %define global_gWINDOWCOLOR_i_s0 39
  %endif
  %ifndef global_gSUNATTR_i_s0
  %define global_gSUNATTR_i_s0 40
  %endif
  %ifndef global_gSUNHAPPY_i_s0
  %define global_gSUNHAPPY_i_s0 41
  %endif
  %ifndef global_gSUNSHOCK_i_s0
  %define global_gSUNSHOCK_i_s0 42
  %endif
  %ifndef global_gRIGHTUP_i_s0
  %define global_gRIGHTUP_i_s0 43
  %endif
  %ifndef global_gLEFTUP_i_s0
  %define global_gLEFTUP_i_s0 44
  %endif
  %ifndef global_gARMSDOWN_i_s0
  %define global_gARMSDOWN_i_s0 45
  %endif
  %ifndef global_gMAXHEIGHT_i_s0
  %define global_gMAXHEIGHT_i_s0 46
  %endif
  %ifndef global_gMAXCOL_i_s0
  %define global_gMAXCOL_i_s0 47
  %endif
  %ifndef global_gGHEIGHT_i_s0
  %define global_gGHEIGHT_i_s0 48
  %endif
  %ifndef global_gGORILLAX_iA_s0
  %define global_gGORILLAX_iA_s0 49
  %endif
  %ifndef global_gGORILLAY_iA_s0
  %define global_gGORILLAY_iA_s0 70
  %endif
  %ifndef global_gTOTALWINS_iA_s0
  %define global_gTOTALWINS_iA_s0 91
  %endif
  %ifndef global_gBCOORX_iA_s0
  %define global_gBCOORX_iA_s0 112
  %endif
  %ifndef global_gBCOORY_iA_s0
  %define global_gBCOORY_iA_s0 133
  %endif
  %ifndef global_gGORD_iA_s0
  %define global_gGORD_iA_s0 154
  %endif
  %ifndef global_gGORL_iA_s0
  %define global_gGORL_iA_s0 175
  %endif
  %ifndef global_gGORR_iA_s0
  %define global_gGORR_iA_s0 196
  %endif
  %ifndef global_gBANL_iA_s0
  %define global_gBANL_iA_s0 217
  %endif
  %ifndef global_gBANR_iA_s0
  %define global_gBANR_iA_s0 238
  %endif
  %ifndef global_gBANU_iA_s0
  %define global_gBANU_iA_s0 259
  %endif
  %ifndef global_gBAND_iA_s0
  %define global_gBAND_iA_s0 280
  %endif
  %ifndef global_gAGAINKEY_S_s0
  %define global_gAGAINKEY_S_s0 301
  %endif
  %ifndef global_gPI_s_s0
  %define global_gPI_s_s0 304
  %endif
  %ifndef global_gSPROWS_S_s0
  %define global_gSPROWS_S_s0 305
  %endif
  %ifndef global_gSPX_i_s0
  %define global_gSPX_i_s0 308
  %endif
  %ifndef global_gSPY_i_s0
  %define global_gSPY_i_s0 309
  %endif
  %ifndef global_gSPI_i_s0
  %define global_gSPI_i_s0 310
  %endif
  %ifndef global_gSPC_S_s0
  %define global_gSPC_S_s0 311
  %endif
  %ifndef global_gCTCOL_i_s0
  %define global_gCTCOL_i_s0 314
  %endif
  %ifndef global_gCTTEXT_S_s0
  %define global_gCTTEXT_S_s0 315
  %endif
  %ifndef global_gCTROW_i_s0
  %define global_gCTROW_i_s0 318
  %endif
  %ifndef global_gSKA_S_s0
  %define global_gSKA_S_s0 319
  %endif
  %ifndef global_gSKA_i_s0
  %define global_gSKA_i_s0 322
  %endif
  %ifndef global_gSKB_i_s0
  %define global_gSKB_i_s0 323
  %endif
  %ifndef global_gSKC_i_s0
  %define global_gSKC_i_s0 324
  %endif
  %ifndef global_gPLAYER1_S_s0
  %define global_gPLAYER1_S_s0 325
  %endif
  %ifndef global_gPLAYER2_S_s0
  %define global_gPLAYER2_S_s0 328
  %endif
  %ifndef global_gNUMGAMES_i_s0
  %define global_gNUMGAMES_i_s0 331
  %endif
  %ifndef global_gGIGAME_S_s0
  %define global_gGIGAME_S_s0 332
  %endif
  %ifndef global_gGIGRAV_S_s0
  %define global_gGIGRAV_S_s0 335
  %endif
  %ifndef global_gGRCHAR_S_s0
  %define global_gGRCHAR_S_s0 338
  %endif
  %ifndef global_gGRX_i_s0
  %define global_gGRX_i_s0 341
  %endif
  %ifndef global_gGRY_i_s0
  %define global_gGRY_i_s0 342
  %endif
  %ifndef global_gBACKCOLOR_i_s0
  %define global_gBACKCOLOR_i_s0 343
  %endif
  %ifndef global_gDGX_i_s0
  %define global_gDGX_i_s0 344
  %endif
  %ifndef global_gDGY_i_s0
  %define global_gDGY_i_s0 345
  %endif
  %ifndef global_gDGARMS_i_s0
  %define global_gDGARMS_i_s0 346
  %endif
  %ifndef global_gGRI_i_s0
  %define global_gGRI_i_s0 347
  %endif
  %ifndef global_gEXPLOSIONCOLOR_i_s0
  %define global_gEXPLOSIONCOLOR_i_s0 348
  %endif
  %ifndef global_gDGI_i_s0
  %define global_gDGI_i_s0 349
  %endif
  %ifndef global_gSNX_i_s0
  %define global_gSNX_i_s0 350
  %endif
  %ifndef global_gSNY_i_s0
  %define global_gSNY_i_s0 351
  %endif
  %ifndef global_gSNMOUTH_i_s0
  %define global_gSNMOUTH_i_s0 352
  %endif
  %ifndef global_gMCX_i_s0
  %define global_gMCX_i_s0 353
  %endif
  %ifndef global_gMCSLOPE_i_s0
  %define global_gMCSLOPE_i_s0 354
  %endif
  %ifndef global_gMCNEWHT_i_s0
  %define global_gMCNEWHT_i_s0 355
  %endif
  %ifndef global_gMCBOTTOM_i_s0
  %define global_gMCBOTTOM_i_s0 356
  %endif
  %ifndef global_gMCHTINC_i_s0
  %define global_gMCHTINC_i_s0 357
  %endif
  %ifndef global_gMCDEFW_i_s0
  %define global_gMCDEFW_i_s0 358
  %endif
  %ifndef global_gMCRANDH_i_s0
  %define global_gMCRANDH_i_s0 359
  %endif
  %ifndef global_gMCWINW_i_s0
  %define global_gMCWINW_i_s0 360
  %endif
  %ifndef global_gMCWINH_i_s0
  %define global_gMCWINH_i_s0 361
  %endif
  %ifndef global_gMCWDIFV_i_s0
  %define global_gMCWDIFV_i_s0 362
  %endif
  %ifndef global_gMCWDIFH_i_s0
  %define global_gMCWDIFH_i_s0 363
  %endif
  %ifndef global_gMCCUR_i_s0
  %define global_gMCCUR_i_s0 364
  %endif
  %ifndef global_gMCBW_i_s0
  %define global_gMCBW_i_s0 365
  %endif
  %ifndef global_gMCBH_i_s0
  %define global_gMCBH_i_s0 366
  %endif
  %ifndef global_gMCCOLOR_i_s0
  %define global_gMCCOLOR_i_s0 367
  %endif
  %ifndef global_gMCC_i_s0
  %define global_gMCC_i_s0 368
  %endif
  %ifndef global_gMCI_i_s0
  %define global_gMCI_i_s0 369
  %endif
  %ifndef global_gMCWINC_i_s0
  %define global_gMCWINC_i_s0 370
  %endif
  %ifndef global_gLASTBUILDING_i_s0
  %define global_gLASTBUILDING_i_s0 371
  %endif
  %ifndef global_gMCLINE_i_s0
  %define global_gMCLINE_i_s0 372
  %endif
  %ifndef global_gMCARROW_i_s0
  %define global_gMCARROW_i_s0 373
  %endif
  %ifndef global_gPLXADJ_i_s0
  %define global_gPLXADJ_i_s0 374
  %endif
  %ifndef global_gPLYADJ_i_s0
  %define global_gPLYADJ_i_s0 375
  %endif
  %ifndef global_gPLI_i_s0
  %define global_gPLI_i_s0 376
  %endif
  %ifndef global_gPLB_i_s0
  %define global_gPLB_i_s0 377
  %endif
  %ifndef global_gPLW_i_s0
  %define global_gPLW_i_s0 378
  %endif
  %ifndef global_gPYJ_i_s0
  %define global_gPYJ_i_s0 379
  %endif
  %ifndef global_gPYROUND_i_s0
  %define global_gPYROUND_i_s0 380
  %endif
  %ifndef global_gPYHIT_i_s0
  %define global_gPYHIT_i_s0 381
  %endif
  %ifndef global_gPYTOSSER_i_s0
  %define global_gPYTOSSER_i_s0 382
  %endif
  %ifndef global_gDSPLAYER_i_s0
  %define global_gDSPLAYER_i_s0 383
  %endif
  %ifndef global_gDSX_i_s0
  %define global_gDSX_i_s0 384
  %endif
  %ifndef global_gDSY_i_s0
  %define global_gDSY_i_s0 385
  %endif
  %ifndef global_gDSRESULT_i_s0
  %define global_gDSRESULT_i_s0 386
  %endif
  %ifndef global_gDSCOL_i_s0
  %define global_gDSCOL_i_s0 387
  %endif
  %ifndef global_gGNROW_i_s0
  %define global_gGNROW_i_s0 388
  %endif
  %ifndef global_gGNCOL_i_s0
  %define global_gGNCOL_i_s0 389
  %endif
  %ifndef global_gDSANGLE_s_s0
  %define global_gDSANGLE_s_s0 390
  %endif
  %ifndef global_gGNRESULT_s_s0
  %define global_gGNRESULT_s_s0 391
  %endif
  %ifndef global_gDSVELOCITY_i_s0
  %define global_gDSVELOCITY_i_s0 392
  %endif
  %ifndef global_gDSI_i_s0
  %define global_gDSI_i_s0 393
  %endif
  %ifndef global_gPSX_i_s0
  %define global_gPSX_i_s0 394
  %endif
  %ifndef global_gPSY_i_s0
  %define global_gPSY_i_s0 395
  %endif
  %ifndef global_gPSANGLE_s_s0
  %define global_gPSANGLE_s_s0 396
  %endif
  %ifndef global_gPSVEL_i_s0
  %define global_gPSVEL_i_s0 397
  %endif
  %ifndef global_gPSPLAYER_i_s0
  %define global_gPSPLAYER_i_s0 398
  %endif
  %ifndef global_gPSRESULT_i_s0
  %define global_gPSRESULT_i_s0 399
  %endif
  %ifndef global_gVDPLAYER_i_s0
  %define global_gVDPLAYER_i_s0 400
  %endif
  %ifndef global_gGNTEXT_S_s0
  %define global_gGNTEXT_S_s0 401
  %endif
  %ifndef global_gGNDONE_i_s0
  %define global_gGNDONE_i_s0 404
  %endif
  %ifndef global_gGNKEY_S_s0
  %define global_gGNKEY_S_s0 405
  %endif
  %ifndef global_gADJUST_i_s0
  %define global_gADJUST_i_s0 408
  %endif
  %ifndef global_gPLAYERHIT_i_s0
  %define global_gPLAYERHIT_i_s0 409
  %endif
  %ifndef global_gDXX_s_s0
  %define global_gDXX_s_s0 410
  %endif
  %ifndef global_gDXY_s_s0
  %define global_gDXY_s_s0 411
  %endif
  %ifndef global_gEGX_s_s0
  %define global_gEGX_s_s0 412
  %endif
  %ifndef global_gEGY_s_s0
  %define global_gEGY_s_s0 413
  %endif
  %ifndef global_gEGRESULT_i_s0
  %define global_gEGRESULT_i_s0 414
  %endif
  %ifndef global_gDXRADIUS_i_s0
  %define global_gDXRADIUS_i_s0 415
  %endif
  %ifndef global_gDXINC_s_s0
  %define global_gDXINC_s_s0 416
  %endif
  %ifndef global_gDXC_s_s0
  %define global_gDXC_s_s0 417
  %endif
  %ifndef global_gEGYADJ_i_s0
  %define global_gEGYADJ_i_s0 418
  %endif
  %ifndef global_gEGXADJ_i_s0
  %define global_gEGXADJ_i_s0 419
  %endif
  %ifndef global_gEGSCLX_s_s0
  %define global_gEGSCLX_s_s0 420
  %endif
  %ifndef global_gEGSCLY_s_s0
  %define global_gEGSCLY_s_s0 421
  %endif
  %ifndef global_gEGCX_s_s0
  %define global_gEGCX_s_s0 422
  %endif
  %ifndef global_gEGCY1_s_s0
  %define global_gEGCY1_s_s0 423
  %endif
  %ifndef global_gEGCY2_s_s0
  %define global_gEGCY2_s_s0 424
  %endif
  %ifndef global_gEGLX1_s_s0
  %define global_gEGLX1_s_s0 425
  %endif
  %ifndef global_gEGLX2_s_s0
  %define global_gEGLX2_s_s0 426
  %endif
  %ifndef global_gEGLY_s_s0
  %define global_gEGLY_s_s0 427
  %endif
  %ifndef global_gEGI_i_s0
  %define global_gEGI_i_s0 428
  %endif
  %ifndef global_gVDI_i_s0
  %define global_gVDI_i_s0 429
  %endif
  %ifndef global_bas_tmp
  %define global_bas_tmp 430
  %endif
  %ifndef global_bas_seed_s0
  %define global_bas_seed_s0 16814
  %endif
  %ifndef global_bas_last_rnd_s0
  %define global_bas_last_rnd_s0 16815
  %endif
  %ifndef global_bas_t0_s0
  %define global_bas_t0_s0 16816
  %endif
  %ifndef global_bas_f0_s0
  %define global_bas_f0_s0 16817
  %endif
  %ifndef global_bas_row_s0
  %define global_bas_row_s0 16818
  %endif
  %ifndef global_bas_col_s0
  %define global_bas_col_s0 16819
  %endif
  %ifndef global_bas_fg_s0
  %define global_bas_fg_s0 16820
  %endif
  %ifndef global_bas_bg_s0
  %define global_bas_bg_s0 16821
  %endif
  %ifndef global_bas_attr_s0
  %define global_bas_attr_s0 16822
  %endif
  %ifndef global_bas_vtop_s0
  %define global_bas_vtop_s0 16823
  %endif
  %ifndef global_bas_vbot_s0
  %define global_bas_vbot_s0 16824
  %endif
  %ifndef global_bas_scr_text_s0
  %define global_bas_scr_text_s0 16825
  %endif
  %ifndef global_bas_gfg_s0
  %define global_bas_gfg_s0 16826
  %endif
  %ifndef global_bas_kbd_port_s0
  %define global_bas_kbd_port_s0 16827
  %endif
  %ifndef global_kb_port_s0
  %define global_kb_port_s0 16828
  %endif
  %ifndef global_kb_seen_s0
  %define global_kb_seen_s0 16829
  %endif
  %ifndef global_kb_was_s0
  %define global_kb_was_s0 16833
  %endif
  %ifndef global_kb_conn_s0
  %define global_kb_conn_s0 16837
  %endif
  %ifndef global_kb_side_s0
  %define global_kb_side_s0 16838
  %endif
  %ifndef global_kb_page_s0
  %define global_kb_page_s0 16839
  %endif
  %ifndef global_kb_page_frame_s0
  %define global_kb_page_frame_s0 16840
  %endif
  %ifndef global_kb_caps_s0
  %define global_kb_caps_s0 16841
  %endif
  %ifndef global_kb_frame_s0
  %define global_kb_frame_s0 16842
  %endif
  %ifndef global_kb_pad_frame_s0
  %define global_kb_pad_frame_s0 16843
  %endif
  %ifndef global_kb_held_s0
  %define global_kb_held_s0 16844
  %endif
  %ifndef global_kb_q_s0
  %define global_kb_q_s0 16972
  %endif
  %ifndef global_kb_qhead_s0
  %define global_kb_qhead_s0 17036
  %endif
  %ifndef global_kb_qn_s0
  %define global_kb_qn_s0 17037
  %endif
  %ifndef global_gp_prev_s0
  %define global_gp_prev_s0 17038
  %endif
  %ifndef global_rep_key_s0
  %define global_rep_key_s0 17049
  %endif
  %ifndef global_rep_frame_s0
  %define global_rep_frame_s0 17050
  %endif
  %ifndef global_bas_line_buf_s0
  %define global_bas_line_buf_s0 17051
  %endif
  %ifndef global_bas_line_len_s0
  %define global_bas_line_len_s0 17307
  %endif
  %ifndef global_bas_fld_start_s0
  %define global_bas_fld_start_s0 17308
  %endif
  %ifndef global_bas_fld_len_s0
  %define global_bas_fld_len_s0 17372
  %endif
  %ifndef global_bas_nfld_s0
  %define global_bas_nfld_s0 17436
  %endif
  %ifndef global_g_scale_s0
  %define global_g_scale_s0 17437
  %endif
  %ifndef global_g_offx_s0
  %define global_g_offx_s0 17438
  %endif
  %ifndef global_g_offy_s0
  %define global_g_offy_s0 17439
  %endif
  %ifndef global_g_lastx_s0
  %define global_g_lastx_s0 17440
  %endif
  %ifndef global_g_lasty_s0
  %define global_g_lasty_s0 17441
  %endif
  %ifndef global_g_mode_s0
  %define global_g_mode_s0 17442
  %endif
  %ifndef global_g_pal_s0
  %define global_g_pal_s0 17443
  %endif
  %ifndef global_g_palset_s0
  %define global_g_palset_s0 17699
  %endif
  %ifndef global_g_fb_s0
  %define global_g_fb_s0 17955
  %endif
  %ifndef global_g_w_s0
  %define global_g_w_s0 17956
  %endif
  %ifndef global_g_h_s0
  %define global_g_h_s0 17957
  %endif
  %ifndef global_g_clean_s0
  %define global_g_clean_s0 17958
  %endif
  %ifndef global_g_ymin_s0
  %define global_g_ymin_s0 17959
  %endif
  %ifndef global_g_ymax_s0
  %define global_g_ymax_s0 18216
  %endif
  %ifndef global_g_rn_s0
  %define global_g_rn_s0 18473
  %endif
  %ifndef global_g_rdir_s0
  %define global_g_rdir_s0 18474
  %endif
  %ifndef global_g_rx0_s0
  %define global_g_rx0_s0 18475
  %endif
  %ifndef global_g_ry0_s0
  %define global_g_ry0_s0 18476
  %endif
  %ifndef global_g_rx1_s0
  %define global_g_rx1_s0 18477
  %endif
  %ifndef global_g_ry1_s0
  %define global_g_ry1_s0 18478
  %endif
  %ifndef global_g_ra_s0
  %define global_g_ra_s0 18479
  %endif
  %ifndef global_g_stk_s0
  %define global_g_stk_s0 18480
  %endif
  %ifndef global_snd_q_freq_s0
  %define global_snd_q_freq_s0 26672
  %endif
  %ifndef global_snd_q_len_s0
  %define global_snd_q_len_s0 27184
  %endif
  %ifndef global_snd_q_on_s0
  %define global_snd_q_on_s0 27696
  %endif
  %ifndef global_snd_qhead_s0
  %define global_snd_qhead_s0 28208
  %endif
  %ifndef global_snd_qcount_s0
  %define global_snd_qcount_s0 28209
  %endif
  %ifndef global_snd_ready_s0
  %define global_snd_ready_s0 28210
  %endif
  %ifndef global_snd_active_s0
  %define global_snd_active_s0 28211
  %endif
  %ifndef global_snd_sounding_s0
  %define global_snd_sounding_s0 28212
  %endif
  %ifndef global_snd_last_s0
  %define global_snd_last_s0 28213
  %endif
  %ifndef global_snd_base_s0
  %define global_snd_base_s0 28214
  %endif
  %ifndef global_snd_tail_s0
  %define global_snd_tail_s0 28215
  %endif
  %ifndef global_snd_head_at_s0
  %define global_snd_head_at_s0 28216
  %endif
  %ifndef global_snd_off_at_s0
  %define global_snd_off_at_s0 28217
  %endif
  %ifndef global_snd_octave_s0
  %define global_snd_octave_s0 28218
  %endif
  %ifndef global_snd_tempo_s0
  %define global_snd_tempo_s0 28219
  %endif
  %ifndef global_snd_length_s0
  %define global_snd_length_s0 28220
  %endif
  %ifndef global_snd_mode_s0
  %define global_snd_mode_s0 28221
  %endif
  %ifndef global_snd_fore_s0
  %define global_snd_fore_s0 28222
  %endif
  %ifndef global_heap_start_s2
  %define global_heap_start_s2 28223
  %endif
  %ifndef global_heap_end_s2
  %define global_heap_end_s2 28224
  %endif
  %ifndef global_first_s2
  %define global_first_s2 28225
  %endif
  %ifndef global_last_s2
  %define global_last_s2 28226
  %endif
  %ifndef global_flist_s2
  %define global_flist_s2 28227
  %endif
  %ifndef global_heap_fixed_s2
  %define global_heap_fixed_s2 28228
  %endif
  %ifndef global_heap_mode_s2
  %define global_heap_mode_s2 28229
  %endif
  %ifndef global___v32_heap_lock
  %define global___v32_heap_lock 28230
  %endif
  %ifndef global_exit_fns_s17
  %define global_exit_fns_s17 28231
  %endif
  %ifndef global_n_exit_fns_s17
  %define global_n_exit_fns_s17 28263
  %endif
  %ifndef global___v32_exit_status
  %define global___v32_exit_status 28264
  %endif
  %ifndef global_v32term_paper
  %define global_v32term_paper 28265
  %endif
  %ifndef global_v32term_ready_s27
  %define global_v32term_ready_s27 28266
  %endif
  %ifndef global_v32term_tty_y_s27
  %define global_v32term_tty_y_s27 28267
  %endif
  %ifndef global_v32term_tty_x_s27
  %define global_v32term_tty_x_s27 28268
  %endif
  %ifndef global_v32term_tty_attr_s27
  %define global_v32term_tty_attr_s27 28269
  %endif
  %ifndef global_v32osk_plain_s27
  %define global_v32osk_plain_s27 28270
  %endif
  %ifndef global_v32osk_shift_s27
  %define global_v32osk_shift_s27 28274
  %endif
  %ifndef global_v32osk_row_s27
  %define global_v32osk_row_s27 28278
  %endif
  %ifndef global_v32osk_col_s27
  %define global_v32osk_col_s27 28279
  %endif
  %ifndef global_v32osk_shifted_s27
  %define global_v32osk_shifted_s27 28280
  %endif
  %ifndef global_v32osk_saved_s27
  %define global_v32osk_saved_s27 28281
  %endif
  %ifndef global_v32_exit_prompt
  %define global_v32_exit_prompt 30201
  %endif
  %ifndef global_v32term_want
  %define global_v32term_want 30202
  %endif
  %ifndef global_v32term_shown
  %define global_v32term_shown 32122
  %endif
  %ifndef global_v32term_dirty
  %define global_v32term_dirty 34042
  %endif
  %ifndef global_v32term_dirty_first
  %define global_v32term_dirty_first 34043
  %endif
  %ifndef global_v32term_dirty_last
  %define global_v32term_dirty_last 34044
  %endif
  %ifndef global_v32term_palette
  %define global_v32term_palette 34045
  %endif
  %ifndef global_v32pad_state_s45
  %define global_v32pad_state_s45 34061
  %endif
  %ifndef global___errno_global
  %define global___errno_global 34072
  %endif
  %ifndef global_handler_s52
  %define global_handler_s52 34073
  %endif
  %ifndef global___threaded
  %define global___threaded 34074
  %endif

__global_scope_initialization:
  push BP
  mov BP, SP
  mov R0, 327680
  mov [global_bas_seed_s0], R0
  mov R0, 7
  mov [global_bas_fg_s0], R0
  mov R0, 23
  mov [global_bas_vbot_s0], R0
  mov R0, 1
  mov [global_bas_scr_text_s0], R0
  mov R0, 15
  mov [global_bas_gfg_s0], R0
  mov R0, -1
  mov [global_bas_kbd_port_s0], R0
  mov R0, -1
  mov [global_kb_frame_s0], R0
  mov R0, -1
  mov [global_kb_pad_frame_s0], R0
  mov R0, 0x3F800000
  mov [global_g_scale_s0], R0
  mov R0, 640
  mov [global_g_w_s0], R0
  mov R0, 360
  mov [global_g_h_s0], R0
  mov R0, -1
  mov [global_snd_last_s0], R0
  mov R0, 4
  mov [global_snd_octave_s0], R0
  mov R0, 120
  mov [global_snd_tempo_s0], R0
  mov R0, 4
  mov [global_snd_length_s0], R0
  mov R0, 1
  mov [global_snd_mode_s0], R0
  mov R0, 1
  mov [global_snd_fore_s0], R0
  mov R0, 1048576
  mov [global_heap_start_s2], R0
  mov R0, 3932159
  mov [global_heap_end_s2], R0
  mov R0, -16777216
  mov [global_v32term_paper], R0
  mov R0, __literal_string_77
  mov [global_v32osk_plain_s27], R0
  mov R0, __literal_string_78
  mov [%eval(global_v32osk_plain_s27+1)], R0
  mov R0, __literal_string_79
  mov [%eval(global_v32osk_plain_s27+2)], R0
  mov R0, __literal_string_80
  mov [%eval(global_v32osk_plain_s27+3)], R0
  mov R0, __literal_string_81
  mov [global_v32osk_shift_s27], R0
  mov R0, __literal_string_82
  mov [%eval(global_v32osk_shift_s27+1)], R0
  mov R0, __literal_string_83
  mov [%eval(global_v32osk_shift_s27+2)], R0
  mov R0, __literal_string_84
  mov [%eval(global_v32osk_shift_s27+3)], R0
  mov R0, 1
  mov [global_v32osk_row_s27], R0
  mov R0, __literal_string_90
  mov [global_v32_exit_prompt], R0
  mov SR, __init_global_v32term_palette
  mov DR, global_v32term_palette
  mov CR, 16
  movs
  mov SP, BP
  pop BP
  ret

__function_select_texture:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out GPU_SelectedTexture, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_select_region:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out GPU_SelectedRegion, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_define_region:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out GPU_RegionMinX, R0
  mov R0, [BP+3]
  out GPU_RegionMinY, R0
  mov R0, [BP+4]
  out GPU_RegionMaxX, R0
  mov R0, [BP+5]
  out GPU_RegionMaxY, R0
  mov R0, [BP+6]
  out GPU_RegionHotSpotX, R0
  mov R0, [BP+7]
  out GPU_RegionHotSpotY, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_set_multiply_color:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out GPU_MultiplyColor, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_set_drawing_scale:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out GPU_DrawingScaleX, R0
  mov R0, [BP+3]
  out GPU_DrawingScaleY, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_clear_screen:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out GPU_ClearColor, R0
  out GPU_Command, GPUCommand_ClearScreen
.return:
  mov SP, BP
  pop BP
  ret

__function_draw_region_zoomed_at:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out GPU_DrawingPointX, R0
  mov R0, [BP+3]
  out GPU_DrawingPointY, R0
  out GPU_Command, GPUCommand_DrawRegionZoomed
.return:
  mov SP, BP
  pop BP
  ret

__function_select_gamepad:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out INP_SelectedGamepad, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_is_connected:
  push BP
  mov BP, SP
  in R0, INP_GamepadConnected
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_left:
  push BP
  mov BP, SP
  in R0, INP_GamepadLeft
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_right:
  push BP
  mov BP, SP
  in R0, INP_GamepadRight
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_up:
  push BP
  mov BP, SP
  in R0, INP_GamepadUp
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_down:
  push BP
  mov BP, SP
  in R0, INP_GamepadDown
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_button_a:
  push BP
  mov BP, SP
  in R0, INP_GamepadButtonA
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_button_b:
  push BP
  mov BP, SP
  in R0, INP_GamepadButtonB
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_button_x:
  push BP
  mov BP, SP
  in R0, INP_GamepadButtonX
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_button_y:
  push BP
  mov BP, SP
  in R0, INP_GamepadButtonY
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_button_l:
  push BP
  mov BP, SP
  in R0, INP_GamepadButtonL
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_button_r:
  push BP
  mov BP, SP
  in R0, INP_GamepadButtonR
.return:
  mov SP, BP
  pop BP
  ret

__function_gamepad_button_start:
  push BP
  mov BP, SP
  in R0, INP_GamepadButtonStart
.return:
  mov SP, BP
  pop BP
  ret

__function_select_sound:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_SelectedSound, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_select_channel:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_SelectedChannel, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_set_sound_loop:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_SoundPlayWithLoop, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_set_sound_loop_start:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_SoundLoopStart, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_set_sound_loop_end:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_SoundLoopEnd, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_set_channel_volume:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_ChannelVolume, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_set_channel_speed:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_ChannelSpeed, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_set_channel_loop:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_ChannelLoopEnabled, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_assign_channel_sound:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_SelectedChannel, R0
  mov R0, [BP+3]
  out SPU_ChannelAssignedSound, R0
.return:
  mov SP, BP
  pop BP
  ret

__function_play_channel:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_SelectedChannel, R0
  out SPU_Command, SPUCommand_PlaySelectedChannel
.return:
  mov SP, BP
  pop BP
  ret

__function_stop_channel:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  out SPU_SelectedChannel, R0
  out SPU_Command, SPUCommand_StopSelectedChannel
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_error:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov R1, R0
  ieq R1, 2
  jt R1, .case_1107
  mov R1, R0
  ieq R1, 3
  jt R1, .case_1108
  mov R1, R0
  ieq R1, 4
  jt R1, .case_1109
  mov R1, R0
  ieq R1, 5
  jt R1, .case_1110
  mov R1, R0
  ieq R1, 6
  jt R1, .case_1111
  mov R1, R0
  ieq R1, 7
  jt R1, .case_1112
  mov R1, R0
  ieq R1, 9
  jt R1, .case_1113
  mov R1, R0
  ieq R1, 11
  jt R1, .case_1114
  mov R1, R0
  ieq R1, 13
  jt R1, .case_1115
  mov R1, R0
  ieq R1, 14
  jt R1, .case_1116
  mov R1, R0
  ieq R1, 28
  jt R1, .case_1117
  mov R1, R0
  ieq R1, 52
  jt R1, .case_1118
  mov R1, R0
  ieq R1, 53
  jt R1, .case_1119
  mov R1, R0
  ieq R1, 54
  jt R1, .case_1120
  mov R1, R0
  ieq R1, 55
  jt R1, .case_1121
  mov R1, R0
  ieq R1, 61
  jt R1, .case_1122
  mov R1, R0
  ieq R1, 62
  jt R1, .case_1123
  mov R1, R0
  ieq R1, 68
  jt R1, .case_1124
  mov R1, R0
  ieq R1, 70
  jt R1, .case_1125
  jmp .case_1126
.case_1107:
  mov R0, __literal_string_55
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1108:
  mov R0, __literal_string_56
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1109:
  mov R0, __literal_string_57
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1110:
  mov R0, __literal_string_58
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1111:
  mov R0, __literal_string_59
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1112:
  mov R0, __literal_string_60
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1113:
  mov R0, __literal_string_61
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1114:
  mov R0, __literal_string_62
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1115:
  mov R0, __literal_string_63
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1116:
  mov R0, __literal_string_64
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1117:
  mov R0, __literal_string_65
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1118:
  mov R0, __literal_string_66
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1119:
  mov R0, __literal_string_67
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1120:
  mov R0, __literal_string_68
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1121:
  mov R0, __literal_string_69
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1122:
  mov R0, __literal_string_70
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1123:
  mov R0, __literal_string_71
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1124:
  mov R0, __literal_string_72
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1125:
  mov R0, __literal_string_73
  mov [BP-1], R0
  jmp .switch_1106_end
.case_1126:
  mov R0, __literal_string_74
  mov [BP-1], R0
  jmp .switch_1106_end
.switch_1106_end:
  mov R0, [BP-1]
  mov [SP], R0
  call __function_bas_msg_end_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_ix1:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+3]
  mov R1, [BP+2]
  mov R1, [R1+2]
  isub R0, R1
  mov [BP+3], R0
  mov R0, [BP+3]
  xor R0, 0x80000000
  mov R1, [BP+2]
  mov R1, [R1+10]
  xor R1, 0x80000000
  ige R0, R1
  jf R0, .if_1213_end
  mov R0, 9
  mov [SP], R0
  call __function_bas_error
.if_1213_end:
  mov R0, [BP+3]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_dim:
  push BP
  mov BP, SP
  isub SP, 7
  mov R0, 1
  mov [BP-3], R0
  mov R0, [BP+2]
  mov [SP], R0
  call __function_bas_erase
  mov R0, [BP+5]
  igt R0, 8
  jf R0, .if_1221_end
  mov R0, 9
  mov [SP], R0
  call __function_bas_error
.if_1221_end:
  lea R0, [BP+5]
  iadd R0, 1
  mov [BP-1], R0
  mov R0, 0
  mov [BP-2], R0
.for_1222_start:
  mov R0, [BP-2]
  mov R1, [BP+5]
  ilt R0, R1
  jf R0, .for_1222_end
  mov R0, [BP-1]
  iadd R0, 1
  mov [BP-1], R0
  mov R0, [R0-1]
  mov [BP-4], R0
  mov R0, [BP-1]
  iadd R0, 1
  mov [BP-1], R0
  mov R0, [R0-1]
  mov [BP-5], R0
  mov R0, [BP-5]
  mov R1, [BP-4]
  ilt R0, R1
  jf R0, .if_1223_end
  mov R0, 9
  mov [SP], R0
  call __function_bas_error
.if_1223_end:
  mov R0, [BP-4]
  mov R1, [BP+2]
  lea R1, [R1+2]
  mov R2, [BP-2]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-5]
  mov R1, [BP-4]
  isub R0, R1
  iadd R0, 1
  mov R1, [BP+2]
  lea R1, [R1+10]
  mov R2, [BP-2]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-3]
  mov R1, [BP+2]
  lea R1, [R1+10]
  mov R2, [BP-2]
  iadd R1, R2
  mov R1, [R1]
  imul R0, R1
  mov [BP-3], R0
.for_1222_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1222_start
.for_1222_end:
  mov R0, 0
  mov [BP-1], R0
  mov R0, [BP+5]
  mov R1, [BP+2]
  mov [R1+1], R0
  mov R0, [BP+4]
  mov R1, [BP+2]
  mov [R1+18], R0
  mov R0, [BP+3]
  mov R1, [BP+2]
  mov [R1+19], R0
  mov R0, [BP-3]
  mov R1, [BP+2]
  mov [R1+20], R0
  mov R0, [BP-3]
  mov [SP], R0
  mov R0, [BP+4]
  mov [SP+1], R0
  call __function_calloc
  mov R1, [BP+2]
  mov [R1], R0
  mov R0, [BP+2]
  mov R0, [R0]
  jt R0, .if_1224_end
  mov R0, 7
  mov [SP], R0
  call __function_bas_error
.if_1224_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_erase:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [BP+2]
  mov R0, [R0]
  jf R0, .if_1218_end
  mov R0, [BP+2]
  mov R0, [R0+19]
  jf R0, .if_1218_end
  mov R0, 0
  mov [BP-1], R0
.for_1219_start:
  mov R0, [BP-1]
  mov R1, [BP+2]
  mov R1, [R1+20]
  ilt R0, R1
  jf R0, .for_1219_end
  mov R0, [BP+2]
  mov R0, [R0]
  mov R1, [BP-1]
  imul R1, 3
  iadd R0, R1
  mov [SP], R0
  call __function_bas_sfree
.for_1219_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1219_start
.for_1219_end:
.if_1218_end:
  mov R0, [BP+2]
  mov R0, [R0]
  jf R0, .if_1220_end
  mov R0, [BP+2]
  mov R0, [R0]
  mov [SP], R0
  call __function_free
.if_1220_end:
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 21
  mov [SP+2], R0
  call __function_memset
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_sset:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, [BP+3]
  mov R1, [BP+2]
  mov R1, [R1+1]
  igt R0, R1
  jf R0, .if_1129_else
  mov R0, [BP+3]
  iadd R0, 8
  and R0, -8
  mov [BP-1], R0
  mov R0, [BP-1]
  mov [SP], R0
  call __function_malloc
  mov [BP-2], R0
  mov R0, [BP-2]
  jt R0, .if_1130_end
  mov R0, 7
  mov [SP], R0
  call __function_bas_error
.if_1130_end:
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP+5]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov [SP+2], R0
  call __function_memcpy
  mov R0, [BP+2]
  mov R0, [R0+1]
  igt R0, 0
  jf R0, .if_1131_end
  mov R0, [BP+2]
  mov R0, [R0+2]
  mov [SP], R0
  call __function_free
.if_1131_end:
  mov R0, [BP-2]
  mov R1, [BP+2]
  mov [R1+2], R0
  mov R0, [BP-1]
  mov R1, [BP+2]
  mov [R1+1], R0
  jmp .if_1129_end
.if_1129_else:
  mov R0, [BP+3]
  igt R0, 0
  jf R0, .if_1132_end
  mov R0, [BP+2]
  mov R0, [R0+2]
  mov R1, [BP+5]
  ine R0, R1
  jf R0, .if_1132_end
  mov R0, [BP+2]
  mov R0, [R0+2]
  mov [SP], R0
  mov R0, [BP+5]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov [SP+2], R0
  call __function_memmove
.if_1132_end:
.if_1129_end:
  mov R0, [BP+3]
  mov R1, [BP+2]
  mov [R1], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_sfree:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov R0, [R0+1]
  igt R0, 0
  jf R0, .if_1138_end
  mov R0, [BP+2]
  mov R0, [R0+2]
  mov [SP], R0
  call __function_free
.if_1138_end:
  mov R0, 0
  mov R1, [BP+2]
  mov [R1+2], R0
  mov R0, 0
  mov R1, [BP+2]
  mov [R1], R0
  mov R0, 0
  mov R1, [BP+2]
  mov [R1+1], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_cat:
  push BP
  mov BP, SP
  isub SP, 7
  mov R0, [BP+3]
  mov R1, [BP+6]
  iadd R0, R1
  mov [SP], R0
  call __function_bas_talloc_s0
  mov [BP-1], R0
  mov R0, [BP-1]
  mov [SP], R0
  mov R0, [BP+5]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov [SP+2], R0
  call __function_memcpy
  mov R0, [BP-1]
  mov R1, [BP+3]
  iadd R0, R1
  mov [SP], R0
  mov R0, [BP+8]
  mov [SP+1], R0
  mov R0, [BP+6]
  mov [SP+2], R0
  call __function_memcpy
  lea R0, [BP-4]
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov R1, [BP+6]
  iadd R0, R1
  mov [SP+2], R0
  call __function_bas_mk_s0
  lea R0, [BP-4]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_scmp:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [BP+2]
  mov R1, [BP+5]
  ilt R0, R1
  jf R0, .cond_else_0
  mov R0, [BP+2]
  jmp .cond_end_1
.cond_else_0:
  mov R0, [BP+5]
.cond_end_1:
  mov [BP-2], R0
  mov R0, 0
  mov [BP-1], R0
.for_1139_start:
  mov R0, [BP-1]
  mov R1, [BP-2]
  ilt R0, R1
  jf R0, .for_1139_end
  mov R0, [BP+4]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  and R0, 255
  mov [BP-3], R0
  mov R0, [BP+7]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  and R0, 255
  mov [BP-4], R0
  mov R0, [BP-3]
  mov R1, [BP-4]
  ine R0, R1
  jf R0, .if_1140_end
  mov R0, [BP-3]
  mov R1, [BP-4]
  ilt R0, R1
  jf R0, .cond_else_2
  mov R0, -1
  jmp .cond_end_3
.cond_else_2:
  mov R0, 1
.cond_end_3:
  jmp .return
.if_1140_end:
.for_1139_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1139_start
.for_1139_end:
  mov R0, [BP+2]
  mov R1, [BP+5]
  ilt R0, R1
  jf R0, .cond_else_4
  mov R0, -1
  jmp .cond_end_5
.cond_else_4:
  mov R0, [BP+2]
  mov R1, [BP+5]
  igt R0, R1
  jf R0, .cond_else_6
  mov R0, 1
  jmp .cond_end_7
.cond_else_6:
  mov R0, 0
.cond_end_7:
.cond_end_5:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_len:
  push BP
  mov BP, SP
  mov R0, [BP+2]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_val:
  push BP
  mov BP, SP
  isub SP, 74
  mov R0, 0
  mov [BP-66], R0
  mov R0, 0
  mov [BP-67], R0
  mov R0, 0
  mov [BP-65], R0
.for_1144_start:
  mov R0, [BP-65]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .for_1144_end
  mov R0, [BP-66]
  ilt R0, 63
  jf R0, .for_1144_end
  mov R0, [BP+4]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ine R0, 32
  jf R0, .if_1145_end
  mov R0, [BP+4]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ine R0, 9
  jf R0, .if_1145_end
  mov R0, [BP+4]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ine R0, 10
  jf R0, .if_1145_end
  mov R0, [BP+4]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  lea R1, [BP-64]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.if_1145_end:
.for_1144_continue:
  mov R0, [BP-65]
  mov R1, R0
  iadd R1, 1
  mov [BP-65], R1
  jmp .for_1144_start
.for_1144_end:
  mov R0, 0
  lea R1, [BP-64]
  mov R2, [BP-66]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-66]
  ige R0, 2
  jf R0, .if_1146_end
  mov R0, [BP-64]
  ieq R0, 38
  jf R0, .if_1146_end
  mov R0, 8
  mov [BP-68], R0
  mov R0, 0
  mov [BP-69], R0
  mov R0, 1
  mov [BP-65], R0
  mov R0, [BP-63]
  ieq R0, 72
  jt R0, .skip_8
  mov R0, [BP-63]
  ieq R0, 104
  jf R0, .if_1147_else
.skip_8:
  mov R0, 16
  mov [BP-68], R0
  mov R0, 2
  mov [BP-65], R0
  jmp .if_1147_end
.if_1147_else:
  mov R0, [BP-63]
  ieq R0, 79
  jt R0, .skip_9
  mov R0, [BP-63]
  ieq R0, 111
  jf R0, .if_1148_end
.skip_9:
  mov R0, 2
  mov [BP-65], R0
.if_1148_end:
.if_1147_end:
.for_1149_start:
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  jf R0, .for_1149_end
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-70], R0
  mov R0, [BP-70]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .if_1150_else
  mov R0, [BP-70]
  isub R0, 48
  mov [BP-70], R0
  jmp .if_1150_end
.if_1150_else:
  mov R0, [BP-70]
  ige R0, 97
  jf R0, .if_1151_else
  mov R0, [BP-70]
  ile R0, 102
  jf R0, .if_1151_else
  mov R0, [BP-70]
  isub R0, 87
  mov [BP-70], R0
  jmp .if_1151_end
.if_1151_else:
  mov R0, [BP-70]
  ige R0, 65
  jf R0, .if_1152_else
  mov R0, [BP-70]
  ile R0, 70
  jf R0, .if_1152_else
  mov R0, [BP-70]
  isub R0, 55
  mov [BP-70], R0
  jmp .if_1152_end
.if_1152_else:
  jmp .for_1149_end
.if_1152_end:
.if_1151_end:
.if_1150_end:
  mov R0, [BP-70]
  mov R1, [BP-68]
  ige R0, R1
  jf R0, .if_1153_end
  jmp .for_1149_end
.if_1153_end:
  mov R0, [BP-69]
  mov R1, [BP-68]
  imul R0, R1
  mov R1, [BP-70]
  iadd R0, R1
  mov [BP-69], R0
.for_1149_continue:
  mov R0, [BP-65]
  mov R1, R0
  iadd R1, 1
  mov [BP-65], R1
  jmp .for_1149_start
.for_1149_end:
  mov R0, [BP-69]
  cif R0
  jmp .return
.if_1146_end:
  mov R0, 0x00000000
  mov [BP-68], R0
  mov R0, 0x3F800000
  mov [BP-69], R0
  mov R0, 0
  mov [BP-70], R0
  mov R0, 0
  mov [BP-71], R0
  mov R0, 0
  mov [BP-72], R0
  mov R0, 0
  mov [BP-65], R0
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 45
  jt R0, .skip_10
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 43
  jf R0, .if_1154_end
.skip_10:
  lea R0, [BP-64]
  mov R1, [BP-65]
  mov R2, R1
  iadd R2, 1
  mov [BP-65], R2
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 45
  mov [BP-67], R0
.if_1154_end:
.for_1155_start:
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .for_1155_end
  mov R0, [BP-68]
  mov R1, 0x41200000
  fmul R0, R1
  lea R1, [BP-64]
  mov R2, [BP-65]
  mov R3, R2
  iadd R3, 1
  mov [BP-65], R3
  iadd R1, R2
  mov R1, [R1]
  isub R1, 48
  cif R1
  fadd R0, R1
  mov [BP-68], R0
  mov R0, 1
  mov [BP-70], R0
.for_1155_continue:
  jmp .for_1155_start
.for_1155_end:
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 46
  jf R0, .if_1156_end
  mov R0, [BP-65]
  mov R1, R0
  iadd R1, 1
  mov [BP-65], R1
.for_1157_start:
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .for_1157_end
  mov R0, [BP-69]
  mov R1, 0x41200000
  fdiv R0, R1
  mov [BP-69], R0
  mov R0, [BP-68]
  lea R1, [BP-64]
  mov R2, [BP-65]
  mov R3, R2
  iadd R3, 1
  mov [BP-65], R3
  iadd R1, R2
  mov R1, [R1]
  isub R1, 48
  cif R1
  mov R2, [BP-69]
  fmul R1, R2
  fadd R0, R1
  mov [BP-68], R0
  mov R0, 1
  mov [BP-70], R0
.for_1157_continue:
  jmp .for_1157_start
.for_1157_end:
.if_1156_end:
  mov R0, [BP-70]
  jf R0, .if_1158_end
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 69
  jt R0, .skip_11
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 101
  jt R0, .skip_11
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 68
  jt R0, .skip_11
  lea R0, [BP-64]
  mov R1, [BP-65]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 100
  jf R0, .if_1158_end
.skip_11:
  mov R0, [BP-65]
  iadd R0, 1
  mov [BP-73], R0
  lea R0, [BP-64]
  mov R1, [BP-73]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 45
  jt R0, .skip_12
  lea R0, [BP-64]
  mov R1, [BP-73]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 43
  jf R0, .if_1159_end
.skip_12:
  lea R0, [BP-64]
  mov R1, [BP-73]
  mov R2, R1
  iadd R2, 1
  mov [BP-73], R2
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 45
  mov [BP-72], R0
.if_1159_end:
  lea R0, [BP-64]
  mov R1, [BP-73]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .if_1160_end
.for_1161_start:
  lea R0, [BP-64]
  mov R1, [BP-73]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .for_1161_end
  mov R0, [BP-71]
  imul R0, 10
  lea R1, [BP-64]
  mov R2, [BP-73]
  mov R3, R2
  iadd R3, 1
  mov [BP-73], R3
  iadd R1, R2
  mov R1, [R1]
  isub R1, 48
  iadd R0, R1
  mov [BP-71], R0
.for_1161_continue:
  jmp .for_1161_start
.for_1161_end:
  mov R0, [BP-71]
  igt R0, 60
  jf R0, .if_1162_end
  mov R0, 60
  mov [BP-71], R0
.if_1162_end:
.for_1163_start:
  mov R0, [BP-71]
  mov R1, R0
  isub R1, 1
  mov [BP-71], R1
  igt R0, 0
  jf R0, .for_1163_end
  mov R0, [BP-72]
  jf R0, .cond_else_13
  mov R0, [BP-68]
  mov R1, 0x41200000
  fdiv R0, R1
  jmp .cond_end_14
.cond_else_13:
  mov R0, [BP-68]
  mov R1, 0x41200000
  fmul R0, R1
.cond_end_14:
  mov [BP-68], R0
.for_1163_continue:
  jmp .for_1163_start
.for_1163_end:
.if_1160_end:
.if_1158_end:
  mov R0, [BP-67]
  jf R0, .cond_else_15
  mov R0, [BP-68]
  xor R0, 0x80000000
  jmp .cond_end_16
.cond_else_15:
  mov R0, [BP-68]
.cond_end_16:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_instr:
  push BP
  mov BP, SP
  isub SP, 3
  mov R0, [BP+2]
  ilt R0, 1
  jf R0, .if_1164_end
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1164_end:
  mov R0, [BP+2]
  mov R1, [BP+3]
  igt R0, R1
  jf R0, .if_1165_end
  mov R0, 0
  jmp .return
.if_1165_end:
  mov R0, [BP+6]
  ieq R0, 0
  jf R0, .if_1166_end
  mov R0, [BP+2]
  jmp .return
.if_1166_end:
  mov R0, [BP+2]
  isub R0, 1
  mov [BP-1], R0
.for_1167_start:
  mov R0, [BP-1]
  mov R1, [BP+6]
  iadd R0, R1
  mov R1, [BP+3]
  ile R0, R1
  jf R0, .for_1167_end
  mov R0, 0
  mov [BP-2], R0
.for_1168_start:
  mov R0, [BP-2]
  mov R1, [BP+6]
  ilt R0, R1
  jf R0, .for_1168_end
  mov R0, [BP+5]
  mov R1, [BP-1]
  mov R2, [BP-2]
  iadd R1, R2
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+8]
  mov R2, [BP-2]
  iadd R1, R2
  mov R1, [R1]
  ieq R0, R1
  jf R0, .for_1168_end
.for_1168_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1168_start
.for_1168_end:
  mov R0, [BP-2]
  mov R1, [BP+6]
  ieq R0, R1
  jf R0, .if_1169_end
  mov R0, [BP-1]
  iadd R0, 1
  jmp .return
.if_1169_end:
.for_1167_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1167_start
.for_1167_end:
  mov R0, 0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_left:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, [BP+6]
  ilt R0, 0
  jf R0, .if_1170_end
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1170_end:
  mov R0, [BP+6]
  mov R1, [BP+3]
  igt R0, R1
  jf R0, .if_1171_end
  mov R0, [BP+3]
  mov [BP+6], R0
.if_1171_end:
  lea R0, [BP-3]
  mov [SP], R0
  mov R0, [BP+5]
  mov [SP+1], R0
  mov R0, [BP+6]
  mov [SP+2], R0
  call __function_bas_copy_s0
  lea R0, [BP-3]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_mid:
  push BP
  mov BP, SP
  isub SP, 9
  mov R0, [BP+6]
  ilt R0, 1
  jf R0, .if_1174_end
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1174_end:
  mov R0, [BP+6]
  mov R1, [BP+3]
  igt R0, R1
  jf R0, .if_1175_end
  mov R0, 0
  mov [BP-3], R0
  mov R0, 0
  mov [BP-2], R0
  mov R0, __literal_string_0
  mov [BP-1], R0
  lea R0, [BP-3]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
  jmp .return
.if_1175_end:
  mov R0, [BP+7]
  ilt R0, 0
  jt R0, .skip_17
  mov R0, [BP+7]
  mov R1, [BP+3]
  mov R2, [BP+6]
  isub R1, R2
  iadd R1, 1
  igt R0, R1
  jf R0, .if_1176_end
.skip_17:
  mov R0, [BP+3]
  mov R1, [BP+6]
  isub R0, R1
  iadd R0, 1
  mov [BP+7], R0
.if_1176_end:
  lea R0, [BP-6]
  mov [SP], R0
  mov R0, [BP+5]
  mov R1, [BP+6]
  iadd R0, R1
  isub R0, 1
  mov [SP+1], R0
  mov R0, [BP+7]
  mov [SP+2], R0
  call __function_bas_copy_s0
  lea R0, [BP-6]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_chr:
  push BP
  mov BP, SP
  isub SP, 7
  mov R0, [BP+3]
  ilt R0, 0
  jt R0, .skip_18
  mov R0, [BP+3]
  igt R0, 255
  jf R0, .if_1177_end
.skip_18:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1177_end:
  mov R0, 1
  mov [SP], R0
  call __function_bas_talloc_s0
  mov [BP-1], R0
  mov R0, [BP+3]
  mov R1, [BP-1]
  mov [R1], R0
  lea R0, [BP-4]
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  call __function_bas_mk_s0
  lea R0, [BP-4]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_istr:
  push BP
  mov BP, SP
  isub SP, 30
  mov R0, 32
  mov [BP-20], R0
  mov R0, [BP+3]
  mov [SP], R0
  lea R0, [BP-20]
  iadd R0, 1
  mov [SP+1], R0
  call __function_bas_inttext_s0
  mov [BP-21], R0
  mov R0, [BP+3]
  ilt R0, 0
  jf R0, .if_1186_end
  lea R0, [BP-24]
  mov [SP], R0
  lea R0, [BP-20]
  iadd R0, 1
  mov [SP+1], R0
  mov R0, [BP-21]
  mov [SP+2], R0
  call __function_bas_copy_s0
  lea R0, [BP-24]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
  jmp .return
.if_1186_end:
  lea R0, [BP-27]
  mov [SP], R0
  lea R0, [BP-20]
  mov [SP+1], R0
  mov R0, [BP-21]
  iadd R0, 1
  mov [SP+2], R0
  call __function_bas_copy_s0
  lea R0, [BP-27]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_ucase:
  push BP
  mov BP, SP
  isub SP, 10
  lea R0, [BP-6]
  mov [SP], R0
  mov R0, [BP+5]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov [SP+2], R0
  call __function_bas_copy_s0
  lea R0, [BP-6]
  lea R1, [BP-3]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
  mov R0, 0
  mov [BP-7], R0
.for_1187_start:
  mov R0, [BP-7]
  mov R1, [BP-3]
  ilt R0, R1
  jf R0, .for_1187_end
  mov R0, [BP-1]
  mov R1, [BP-7]
  iadd R0, R1
  mov R0, [R0]
  ige R0, 97
  jf R0, .if_1188_end
  mov R0, [BP-1]
  mov R1, [BP-7]
  iadd R0, R1
  mov R0, [R0]
  ile R0, 122
  jf R0, .if_1188_end
  mov R0, [BP-1]
  mov R1, [BP-7]
  iadd R0, R1
  mov R1, [R0]
  isub R1, 32
  mov [R0], R1
  mov R0, R1
.if_1188_end:
.for_1187_continue:
  mov R0, [BP-7]
  mov R1, R0
  iadd R1, 1
  mov [BP-7], R1
  jmp .for_1187_start
.for_1187_end:
  lea R0, [BP-3]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_lcase:
  push BP
  mov BP, SP
  isub SP, 10
  lea R0, [BP-6]
  mov [SP], R0
  mov R0, [BP+5]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov [SP+2], R0
  call __function_bas_copy_s0
  lea R0, [BP-6]
  lea R1, [BP-3]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
  mov R0, 0
  mov [BP-7], R0
.for_1189_start:
  mov R0, [BP-7]
  mov R1, [BP-3]
  ilt R0, R1
  jf R0, .for_1189_end
  mov R0, [BP-1]
  mov R1, [BP-7]
  iadd R0, R1
  mov R0, [R0]
  ige R0, 65
  jf R0, .if_1190_end
  mov R0, [BP-1]
  mov R1, [BP-7]
  iadd R0, R1
  mov R0, [R0]
  ile R0, 90
  jf R0, .if_1190_end
  mov R0, [BP-1]
  mov R1, [BP-7]
  iadd R0, R1
  mov R1, [R0]
  iadd R1, 32
  mov [R0], R1
  mov R0, R1
.if_1190_end:
.for_1189_continue:
  mov R0, [BP-7]
  mov R1, R0
  iadd R1, 1
  mov [BP-7], R1
  jmp .for_1189_start
.for_1189_end:
  lea R0, [BP-3]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_space:
  push BP
  mov BP, SP
  isub SP, 6
  lea R0, [BP-3]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, 32
  mov [SP+2], R0
  call __function_bas_string
  lea R0, [BP-3]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_string:
  push BP
  mov BP, SP
  isub SP, 8
  mov R0, [BP+3]
  ilt R0, 0
  jt R0, .skip_19
  mov R0, [BP+4]
  ilt R0, 0
  jt R0, .skip_19
  mov R0, [BP+4]
  igt R0, 255
  jf R0, .if_1193_end
.skip_19:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1193_end:
  mov R0, [BP+3]
  mov [SP], R0
  call __function_bas_talloc_s0
  mov [BP-1], R0
  mov R0, 0
  mov [BP-2], R0
.for_1194_start:
  mov R0, [BP-2]
  mov R1, [BP+3]
  ilt R0, R1
  jf R0, .for_1194_end
  mov R0, [BP+4]
  mov R1, [BP-1]
  mov R2, [BP-2]
  iadd R1, R2
  mov [R1], R0
.for_1194_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1194_start
.for_1194_end:
  lea R0, [BP-5]
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov [SP+2], R0
  call __function_bas_mk_s0
  lea R0, [BP-5]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_cint:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [BP+2]
  mov [SP], R0
  call __function_floorf
  mov [BP-1], R0
  mov R0, [BP+2]
  mov R1, [BP-1]
  fsub R0, R1
  mov [BP-2], R0
  mov R0, [BP-1]
  cfi R0
  mov [BP-3], R0
  mov R0, [BP-2]
  mov R1, 0x3F000000
  fgt R0, R1
  jt R0, .skip_20
  mov R0, [BP-2]
  mov R1, 0x3F000000
  feq R0, R1
  jf R0, .if_1197_end
  mov R0, [BP-3]
  and R0, 1
  jf R0, .if_1197_end
.skip_20:
  mov R0, [BP-3]
  mov R1, R0
  iadd R1, 1
  mov [BP-3], R1
.if_1197_end:
  mov R0, [BP-3]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_idiv:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+3]
  ieq R0, 0
  jf R0, .if_1198_end
  mov R0, 11
  mov [SP], R0
  call __function_bas_error
.if_1198_end:
  mov R0, [BP+2]
  mov R1, [BP+3]
  idiv R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_mod:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+3]
  ieq R0, 0
  jf R0, .if_1199_end
  mov R0, 11
  mov [SP], R0
  call __function_bas_error
.if_1199_end:
  mov R0, [BP+2]
  mov R1, [BP+3]
  imod R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_fdiv:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+3]
  mov R1, 0x00000000
  feq R0, R1
  jf R0, .if_1200_end
  mov R0, 11
  mov [SP], R0
  call __function_bas_error
.if_1200_end:
  mov R0, [BP+2]
  mov R1, [BP+3]
  fdiv R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_rnd:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov R1, 0x00000000
  flt R0, R1
  jf R0, .if_1208_end
  mov R0, [BP+2]
  cfi R0
  mov [BP-1], R0
  mov R0, [BP-1]
  mov R1, [BP-1]
  mov R2, R1
  ilt R2, 0
  imul R2, -1
  xor R1, R2
  shl R1, -8
  xor R1, R2
  xor R0, R1
  mov R1, [BP-1]
  shl R1, 4
  xor R0, R1
  and R0, 16777215
  mov [global_bas_seed_s0], R0
.if_1208_end:
  mov R0, [BP+2]
  mov R1, 0x00000000
  feq R0, R1
  jf R0, .if_1209_end
  mov R0, [global_bas_last_rnd_s0]
  jmp .return
.if_1209_end:
  mov R0, [global_bas_seed_s0]
  imul R0, 16598013
  iadd R0, 12820163
  and R0, 16777215
  mov [global_bas_seed_s0], R0
  mov R0, [global_bas_seed_s0]
  cif R0
  mov R1, 0x4B800000
  fdiv R0, R1
  mov [global_bas_last_rnd_s0], R0
  mov R0, [global_bas_last_rnd_s0]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_randomize:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [BP+2]
  cfi R0
  mov R1, [BP+2]
  mov [BP-2], R0
  mov [BP-3], R1
  mov R2, [BP+2]
  mov [SP], R2
  call __function_floorf
  mov R2, R0
  mov R0, [BP-2]
  mov R1, [BP-3]
  fsub R1, R2
  mov R2, 0x47800000
  fmul R1, R2
  cfi R1
  xor R0, R1
  mov [BP-1], R0
  mov R0, [global_bas_seed_s0]
  and R0, 255
  mov R1, [BP-1]
  and R1, 65535
  shl R1, 8
  or R0, R1
  and R0, 16777215
  mov [global_bas_seed_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_timer:
  push BP
  mov BP, SP
  isub SP, 2
  call __function_snd_pump_s0
  mov R0, [global_bas_t0_s0]
  cif R0
  mov [BP-2], R0
  call __function_get_frame_counter
  mov R1, R0
  mov R0, [BP-2]
  mov R2, [global_bas_f0_s0]
  isub R1, R2
  cif R1
  mov R2, 0x42700000
  fdiv R1, R2
  fadd R0, R1
  mov [BP-1], R0
.for_1210_start:
  mov R0, [BP-1]
  mov R1, 0x47A8C000
  fge R0, R1
  jf R0, .for_1210_end
  mov R0, [BP-1]
  mov R1, 0x47A8C000
  fsub R0, R1
  mov [BP-1], R0
.for_1210_continue:
  jmp .for_1210_start
.for_1210_end:
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_init:
  push BP
  mov BP, SP
  isub SP, 9
  mov R0, 0
  mov [global_v32_exit_prompt], R0
  call __function_v32term_init
  mov R0, 0
  mov [BP-1], R0
.for_1682_start:
  mov R0, [BP-1]
  ilt R0, 16
  jf R0, .for_1682_end
  mov R0, __const_bas_cga_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov R1, global_v32term_palette
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1682_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1682_start
.for_1682_end:
  mov R0, [__const_bas_cga_s0]
  mov [global_v32term_paper], R0
  mov R0, 28672
  mov [global_bas_attr_s0], R0
  mov R0, 0
  mov [BP-1], R0
.for_1683_start:
  mov R0, [BP-1]
  ilt R0, 1920
  jf R0, .for_1683_end
  mov R0, 32
  mov R1, global_v32term_want
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1683_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1683_start
.for_1683_end:
  mov R0, [global_v32term_paper]
  mov [SP], R0
  call __function_clear_screen
  call __function_v32term_redraw
  mov R0, -1
  mov [SP], R0
  call __function_select_texture
  mov R0, 20
  mov [SP], R0
  call __function_select_region
  call __function_bas_region_min_x_s0
  mov [BP-2], R0
  call __function_bas_region_min_y_s0
  mov [BP-3], R0
  mov R0, 1200
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-2]
  iadd R0, 1
  mov [SP], R0
  mov R0, [BP-3]
  iadd R0, 1
  mov [SP+1], R0
  mov R0, [BP-2]
  iadd R0, 1
  mov [SP+2], R0
  mov R0, [BP-3]
  iadd R0, 1
  mov [SP+3], R0
  mov R0, [BP-2]
  iadd R0, 1
  mov [SP+4], R0
  mov R0, [BP-3]
  iadd R0, 1
  mov [SP+5], R0
  call __function_define_region
  mov R0, 0
  mov [SP], R0
  call __function_bas_screen
  mov R0, [BP+2]
  mov [global_bas_kbd_port_s0], R0
  call __function_get_time
  mov [global_bas_t0_s0], R0
  call __function_get_frame_counter
  mov [global_bas_f0_s0], R0
  call __function_kb_probe_s0
  mov R0, 0
  mov [global_kb_qn_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_end:
  push BP
  mov BP, SP
  isub SP, 2
  call __function_bas_finish_files_s0
  mov R0, [global_bas_attr_s0]
  mov [BP-1], R0
  mov R0, [global_bas_col_s0]
  igt R0, 0
  jf R0, .if_1687_end
  call __function_bas_newline_s0
.if_1687_end:
  mov R0, 57344
  mov [global_bas_attr_s0], R0
  mov R0, __literal_string_17
  mov [SP], R0
  call __function_bas_puts_s0
  mov R0, [BP-1]
  mov [global_bas_attr_s0], R0
  call __function_bas_wait_end_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_ps:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, 0
  mov [BP-1], R0
.for_1238_start:
  mov R0, [BP-1]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .for_1238_end
  mov R0, [BP+4]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_putc_s0
.for_1238_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1238_start
.for_1238_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_pi:
  push BP
  mov BP, SP
  isub SP, 22
  mov R0, [BP+2]
  mov [SP], R0
  lea R0, [BP-20]
  mov [SP+1], R0
  call __function_bas_inttext_s0
  mov R0, [BP+2]
  ige R0, 0
  jf R0, .if_1297_end
  mov R0, 32
  mov [SP], R0
  call __function_bas_putc_s0
.if_1297_end:
  lea R0, [BP-20]
  mov [SP], R0
  call __function_bas_puts_s0
  mov R0, 32
  mov [SP], R0
  call __function_bas_putc_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_ptab:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  isub R0, 1
  imod R0, 80
  iadd R0, 80
  imod R0, 80
  mov [BP+2], R0
  mov R0, [global_bas_col_s0]
  mov R1, [BP+2]
  igt R0, R1
  jf R0, .if_1301_end
  call __function_bas_newline_s0
.if_1301_end:
.for_1302_start:
  mov R0, [global_bas_col_s0]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .for_1302_end
  mov R0, 32
  mov [SP], R0
  call __function_bas_putc_s0
.for_1302_continue:
  jmp .for_1302_start
.for_1302_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_pnl:
  push BP
  mov BP, SP
  call __function_bas_newline_s0
  call __function_v32term_flush
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_pend:
  push BP
  mov BP, SP
  call __function_v32term_flush
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_input:
  push BP
  mov BP, SP
  isub SP, 3
.for_1455_start:
  mov R0, [BP+5]
  jf R0, .if_1456_end
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
.if_1456_end:
  mov R0, [BP+5]
  jf R0, .skip_21
  mov R0, [BP+6]
  jt R0, .if_1457_end
.skip_21:
  mov R0, __literal_string_75
  mov [SP], R0
  call __function_bas_puts_s0
.if_1457_end:
  call __function_bas_readline_s0
  mov R0, [BP+7]
  mov [SP], R0
  call __function_bas_split_s0
  jf R0, .if_1458_end
  jmp .return
.if_1458_end:
  mov R0, __literal_string_76
  mov [SP], R0
  call __function_bas_puts_s0
  call __function_bas_newline_s0
.for_1455_continue:
  jmp .for_1455_start
.for_1455_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_in_s:
  push BP
  mov BP, SP
  isub SP, 6
  lea R0, [BP-3]
  mov [SP], R0
  mov R0, global_bas_line_buf_s0
  mov R1, global_bas_fld_start_s0
  mov R2, [BP+3]
  iadd R1, R2
  mov R1, [R1]
  iadd R0, R1
  mov [SP+1], R0
  mov R0, global_bas_fld_len_s0
  mov R1, [BP+3]
  iadd R0, R1
  mov R0, [R0]
  mov [SP+2], R0
  call __function_bas_mk_s0
  lea R0, [BP-3]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_inkey:
  push BP
  mov BP, SP
  isub SP, 11
  call __function_kb_probe_s0
  mov R0, [global_kb_qn_s0]
  ieq R0, 0
  jf R0, .if_1392_end
  call __function_v32term_flush
  call __function_bas_end_frame_s0
  call __function_kb_probe_s0
.if_1392_end:
  call __function_kb_pop_s0
  mov [BP-1], R0
  mov R0, [BP-1]
  ieq R0, 0
  jf R0, .if_1393_end
  mov R0, 0
  mov [BP-4], R0
  mov R0, 0
  mov [BP-3], R0
  mov R0, __literal_string_0
  mov [BP-2], R0
  lea R0, [BP-4]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
  jmp .return
.if_1393_end:
  mov R0, [BP-1]
  ige R0, 256
  jf R0, .if_1394_end
  mov R0, 2
  mov [SP], R0
  call __function_bas_talloc_s0
  mov [BP-5], R0
  mov R0, 0
  mov R1, [BP-5]
  mov [R1], R0
  mov R0, [BP-1]
  isub R0, 256
  mov R1, [BP-5]
  mov [R1+1], R0
  lea R0, [BP-8]
  mov [SP], R0
  mov R0, [BP-5]
  mov [SP+1], R0
  mov R0, 2
  mov [SP+2], R0
  call __function_bas_mk_s0
  lea R0, [BP-8]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
  jmp .return
.if_1394_end:
  lea R0, [BP-7]
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_bas_chr
  lea R0, [BP-7]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_cls:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, [BP+2]
  ine R0, 0x80000000
  jf R0, .if_1319_end
  mov R0, [BP+2]
  ilt R0, 0
  jt R0, .skip_22
  mov R0, [BP+2]
  igt R0, 2
  jf R0, .if_1319_end
.skip_22:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1319_end:
  mov R0, [BP+2]
  ieq R0, 2
  jt R0, .skip_23
  mov R0, [BP+2]
  ieq R0, 0x80000000
  jf R0, .if_1320_end
.skip_23:
  mov R0, [global_bas_vtop_s0]
  igt R0, 0
  jt R0, .skip_24
  mov R0, [global_bas_vbot_s0]
  ilt R0, 23
  jf R0, .if_1320_end
.skip_24:
  mov R0, [global_bas_vtop_s0]
  imul R0, 80
  mov [BP-1], R0
.for_1321_start:
  mov R0, [BP-1]
  mov R1, [global_bas_vbot_s0]
  iadd R1, 1
  imul R1, 80
  ilt R0, R1
  jf R0, .for_1321_end
  mov R0, 32
  mov R1, global_v32term_want
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1321_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1321_start
.for_1321_end:
  mov R0, [global_bas_vtop_s0]
  imul R0, 80
  mov [SP], R0
  mov R0, [global_bas_vbot_s0]
  iadd R0, 1
  imul R0, 80
  isub R0, 1
  mov [SP+1], R0
  call __function_v32term_dirty_range
  mov R0, 0
  mov [SP], R0
  mov R0, [global_bas_vtop_s0]
  imul R0, 15
  mov [SP+1], R0
  mov R0, 640
  mov [SP+2], R0
  mov R0, [global_bas_vbot_s0]
  mov R1, [global_bas_vtop_s0]
  isub R0, R1
  iadd R0, 1
  imul R0, 15
  mov [SP+3], R0
  mov R0, [global_v32term_paper]
  mov [SP+4], R0
  call __function_g_rect_px_s0
  mov R0, [global_bas_vtop_s0]
  imul R0, 15
  mov [SP], R0
  mov R0, [global_bas_vbot_s0]
  iadd R0, 1
  imul R0, 15
  isub R0, 1
  mov [SP+1], R0
  call __function_g_cls_rows_s0
  mov R0, [global_bas_vtop_s0]
  mov [global_bas_row_s0], R0
  mov R0, 0
  mov [global_bas_col_s0], R0
  jmp .return
.if_1320_end:
  mov R0, [global_bas_scr_text_s0]
  jf R0, .if_1322_end
  mov R0, 0
  mov [BP-1], R0
.for_1323_start:
  mov R0, [BP-1]
  ilt R0, 1920
  jf R0, .for_1323_end
  mov R0, 32
  mov R1, global_v32term_shown
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
  mov R1, global_v32term_want
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1323_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1323_start
.for_1323_end:
  mov R0, 0
  mov [global_bas_scr_text_s0], R0
.if_1322_end:
  mov R0, 0
  mov [global_v32term_dirty], R0
  mov R0, [global_v32term_paper]
  mov [SP], R0
  call __function_clear_screen
  mov R0, -1
  mov [SP], R0
  mov R0, -1
  mov [SP+1], R0
  call __function_g_cls_rows_s0
  mov R0, [global_bas_vtop_s0]
  mov [global_bas_row_s0], R0
  mov R0, 0
  mov [global_bas_col_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_locate:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  jf R0, .if_1307_end
  mov R0, [BP+3]
  ilt R0, 1
  jt R0, .skip_25
  mov R0, [BP+3]
  igt R0, 25
  jf R0, .if_1308_end
.skip_25:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1308_end:
  mov R0, [BP+3]
  igt R0, 24
  jf R0, .cond_else_26
  mov R0, 24
  jmp .cond_end_27
.cond_else_26:
  mov R0, [BP+3]
.cond_end_27:
  isub R0, 1
  mov [global_bas_row_s0], R0
.if_1307_end:
  mov R0, [BP+4]
  jf R0, .if_1309_end
  mov R0, [BP+5]
  ilt R0, 1
  jt R0, .skip_28
  mov R0, [BP+5]
  igt R0, 80
  jf R0, .if_1310_end
.skip_28:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1310_end:
  mov R0, [BP+5]
  isub R0, 1
  mov [global_bas_col_s0], R0
.if_1309_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_color:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  jf R0, .if_1311_end
  mov R0, [BP+3]
  ilt R0, 0
  jt R0, .skip_29
  mov R0, [BP+3]
  igt R0, 31
  jf R0, .if_1312_end
.skip_29:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1312_end:
  mov R0, [BP+3]
  and R0, 15
  mov [global_bas_fg_s0], R0
  mov R0, [BP+3]
  mov [global_bas_gfg_s0], R0
  mov R0, [global_bas_fg_s0]
  shl R0, 12
  mov [global_bas_attr_s0], R0
.if_1311_end:
  mov R0, [BP+4]
  jf R0, .if_1313_end
  mov R0, [BP+5]
  igt R0, 15
  jf R0, .if_1314_end
  mov R0, [BP+5]
  ilt R0, 256
  jf R0, .if_1314_end
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1314_end:
  mov R0, [BP+5]
  mov R1, [global_bas_bg_s0]
  ine R0, R1
  jf R0, .if_1315_end
  mov R0, [BP+5]
  mov [global_bas_bg_s0], R0
  mov R0, [BP+5]
  mov [SP], R0
  call __function_bas_gcolor
  mov [global_v32term_paper], R0
  call __function_g_background_changed_s0
.if_1315_end:
.if_1313_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_vsync:
  push BP
  mov BP, SP
  call __function_v32term_flush
  call __function_bas_end_frame_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_screen:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, 640
  mov [BP-1], R0
  mov R0, 360
  mov [BP-2], R0
  mov R0, [BP+2]
  mov [global_g_mode_s0], R0
  mov R0, [BP+2]
  isub R0, 1
  mov R1, R0
  ilt R1, 0
  jt R1, .switch_1480_end
  mov R1, R0
  igt R1, 12
  jt R1, .switch_1480_end
  mov R1, .jtab_30
  iadd R1, R0
  mov R1, [R1]
  jmp R1
.jtab_30:
  pointer .case_1481
  pointer .case_1484
  pointer .switch_1480_end
  pointer .switch_1480_end
  pointer .switch_1480_end
  pointer .switch_1480_end
  pointer .case_1482
  pointer .case_1485
  pointer .case_1486
  pointer .case_1487
  pointer .case_1488
  pointer .case_1489
  pointer .case_1483
.case_1481:
.case_1482:
.case_1483:
  mov R0, 320
  mov [BP-1], R0
  mov R0, 200
  mov [BP-2], R0
  jmp .switch_1480_end
.case_1484:
.case_1485:
  mov R0, 640
  mov [BP-1], R0
  mov R0, 200
  mov [BP-2], R0
  jmp .switch_1480_end
.case_1486:
.case_1487:
  mov R0, 640
  mov [BP-1], R0
  mov R0, 350
  mov [BP-2], R0
  jmp .switch_1480_end
.case_1488:
.case_1489:
  mov R0, 640
  mov [BP-1], R0
  mov R0, 480
  mov [BP-2], R0
  jmp .switch_1480_end
.switch_1480_end:
  mov R0, 0x44200000
  mov R1, [BP-1]
  cif R1
  fdiv R0, R1
  mov [BP-3], R0
  mov R0, 0x43B40000
  mov R1, [BP-2]
  cif R1
  fdiv R0, R1
  mov [BP-4], R0
  mov R0, [BP-3]
  mov R1, [BP-4]
  flt R0, R1
  jf R0, .cond_else_31
  mov R0, [BP-3]
  jmp .cond_end_32
.cond_else_31:
  mov R0, [BP-4]
.cond_end_32:
  mov [global_g_scale_s0], R0
  mov R0, 0x44200000
  mov R1, [BP-1]
  cif R1
  mov R2, [global_g_scale_s0]
  fmul R1, R2
  fsub R0, R1
  mov R1, 0x40000000
  fdiv R0, R1
  mov [global_g_offx_s0], R0
  mov R0, 0x43B40000
  mov R1, [BP-2]
  cif R1
  mov R2, [global_g_scale_s0]
  fmul R1, R2
  fsub R0, R1
  mov R1, 0x40000000
  fdiv R0, R1
  mov [global_g_offy_s0], R0
  mov R0, [BP+2]
  ieq R0, 0
  jf R0, .cond_else_33
  mov R0, [global_bas_fg_s0]
  jmp .cond_end_34
.cond_else_33:
  mov R0, 15
.cond_end_34:
  mov [global_bas_gfg_s0], R0
  mov R0, [BP-1]
  mov [SP], R0
  mov R0, [BP-2]
  mov [SP+1], R0
  call __function_g_screen_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_pset:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [BP+4]
  jf R0, .cond_else_35
  mov R0, [BP+5]
  jmp .cond_end_36
.cond_else_35:
  mov R0, [BP+6]
  jf R0, .cond_else_37
  mov R0, [global_bas_bg_s0]
  jmp .cond_end_38
.cond_else_37:
  mov R0, [global_bas_gfg_s0]
.cond_end_38:
.cond_end_36:
  mov [BP-1], R0
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP-1]
  mov [SP+2], R0
  call __function_g_plot_s0
  call __function_g_run_flush_s0
  mov R0, [BP+2]
  mov [global_g_lastx_s0], R0
  mov R0, [BP+3]
  mov [global_g_lasty_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_line:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, [BP+7]
  jf R0, .cond_else_39
  mov R0, [BP+8]
  jmp .cond_end_40
.cond_else_39:
  mov R0, [global_bas_gfg_s0]
.cond_end_40:
  mov [BP-1], R0
  mov R0, [BP+2]
  jt R0, .if_1589_end
  mov R0, [global_g_lastx_s0]
  mov [BP+3], R0
  mov R0, [global_g_lasty_s0]
  mov [BP+4], R0
.if_1589_end:
  mov R0, [BP+9]
  ieq R0, 2
  jf R0, .if_1590_else
  mov R0, [BP+3]
  mov [SP], R0
  mov R0, [BP+4]
  mov [SP+1], R0
  mov R0, [BP+5]
  mov [SP+2], R0
  mov R0, [BP+6]
  mov [SP+3], R0
  mov R0, [BP-1]
  mov [SP+4], R0
  call __function_g_fill_s0
  jmp .if_1590_end
.if_1590_else:
  mov R0, [BP+9]
  ieq R0, 1
  jf R0, .if_1591_else
  mov R0, [BP+3]
  mov [SP], R0
  mov R0, [BP+4]
  mov [SP+1], R0
  mov R0, [BP+5]
  mov [SP+2], R0
  mov R0, [BP+4]
  mov [SP+3], R0
  mov R0, [BP-1]
  mov [SP+4], R0
  call __function_g_fill_s0
  mov R0, [BP+3]
  mov [SP], R0
  mov R0, [BP+6]
  mov [SP+1], R0
  mov R0, [BP+5]
  mov [SP+2], R0
  mov R0, [BP+6]
  mov [SP+3], R0
  mov R0, [BP-1]
  mov [SP+4], R0
  call __function_g_fill_s0
  mov R0, [BP+3]
  mov [SP], R0
  mov R0, [BP+4]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov [SP+2], R0
  mov R0, [BP+6]
  mov [SP+3], R0
  mov R0, [BP-1]
  mov [SP+4], R0
  call __function_g_fill_s0
  mov R0, [BP+5]
  mov [SP], R0
  mov R0, [BP+4]
  mov [SP+1], R0
  mov R0, [BP+5]
  mov [SP+2], R0
  mov R0, [BP+6]
  mov [SP+3], R0
  mov R0, [BP-1]
  mov [SP+4], R0
  call __function_g_fill_s0
  jmp .if_1591_end
.if_1591_else:
  mov R0, [BP+3]
  mov [SP], R0
  mov R0, [BP+4]
  mov [SP+1], R0
  mov R0, [BP+5]
  mov [SP+2], R0
  mov R0, [BP+6]
  mov [SP+3], R0
  mov R0, [BP-1]
  mov [SP+4], R0
  call __function_g_bres_s0
.if_1591_end:
.if_1590_end:
  mov R0, [BP+5]
  mov [global_g_lastx_s0], R0
  mov R0, [BP+6]
  mov [global_g_lasty_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_circle:
  push BP
  mov BP, SP
  isub SP, 7
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+4]
  cif R0
  mov [SP+2], R0
  mov R0, [BP+4]
  cif R0
  mov [SP+3], R0
  mov R0, 0x00000000
  mov [SP+4], R0
  mov R0, 0x40C90FDB
  mov [SP+5], R0
  mov R0, [BP+5]
  jf R0, .cond_else_41
  mov R0, [BP+6]
  jmp .cond_end_42
.cond_else_41:
  mov R0, [global_bas_gfg_s0]
.cond_end_42:
  mov [SP+6], R0
  call __function_g_curve_s0
  mov R0, [BP+2]
  mov [global_g_lastx_s0], R0
  mov R0, [BP+3]
  mov [global_g_lasty_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_gcolor:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  ilt R0, 0
  jt R0, .skip_43
  mov R0, [BP+2]
  igt R0, 255
  jf R0, .if_1477_end
.skip_43:
  mov R0, [BP+2]
  jmp .return
.if_1477_end:
  mov R0, global_g_palset_s0
  mov R1, [BP+2]
  iadd R0, R1
  mov R0, [R0]
  jf R0, .if_1478_end
  mov R0, global_g_pal_s0
  mov R1, [BP+2]
  iadd R0, R1
  mov R0, [R0]
  jmp .return
.if_1478_end:
  mov R0, [BP+2]
  ilt R0, 16
  jf R0, .if_1479_end
  mov R0, __const_bas_cga_s0
  mov R1, [BP+2]
  iadd R0, R1
  mov R0, [R0]
  jmp .return
.if_1479_end:
  mov R0, -16777216
  mov R1, [BP+2]
  and R1, 3
  imul R1, 85
  shl R1, 16
  or R0, R1
  mov R1, [BP+2]
  mov R2, R1
  ilt R2, 0
  imul R2, -1
  xor R1, R2
  shl R1, -2
  xor R1, R2
  and R1, 7
  imul R1, 36
  shl R1, 8
  or R0, R1
  mov R1, [BP+2]
  mov R2, R1
  ilt R2, 0
  imul R2, -1
  xor R1, R2
  shl R1, -5
  xor R1, R2
  and R1, 7
  imul R1, 36
  or R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_arc:
  push BP
  mov BP, SP
  isub SP, 16
  mov R0, [BP+5]
  jf R0, .cond_else_44
  mov R0, [BP+6]
  jmp .cond_end_45
.cond_else_44:
  mov R0, [global_bas_gfg_s0]
.cond_end_45:
  mov [BP-1], R0
  mov R0, [BP+4]
  cif R0
  mov [BP-2], R0
  mov R0, [BP+4]
  cif R0
  mov [BP-3], R0
  mov R0, [BP+4]
  ilt R0, 0
  jf R0, .if_1593_end
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1593_end:
  mov R0, [BP+11]
  jt R0, .if_1594_end
  mov R0, 0x3F800000
  mov [BP+12], R0
.if_1594_end:
  mov R0, [BP+12]
  mov R1, 0x00000000
  flt R0, R1
  jf R0, .if_1595_end
  mov R0, [BP+12]
  xor R0, 0x80000000
  mov [BP+12], R0
.if_1595_end:
  mov R0, [BP+12]
  mov R1, 0x00000000
  fgt R0, R1
  jf R0, .if_1596_else
  mov R0, [BP+12]
  mov R1, 0x3F800000
  flt R0, R1
  jf R0, .if_1596_else
  mov R0, [BP+4]
  cif R0
  mov R1, [BP+12]
  fmul R0, R1
  mov [BP-3], R0
  jmp .if_1596_end
.if_1596_else:
  mov R0, [BP+12]
  mov R1, 0x3F800000
  fgt R0, R1
  jf R0, .if_1597_end
  mov R0, [BP+4]
  cif R0
  mov R1, [BP+12]
  fdiv R0, R1
  mov [BP-2], R0
.if_1597_end:
.if_1596_end:
  mov R0, [BP+7]
  jt R0, .if_1598_end
  mov R0, 0x00000000
  mov [BP+8], R0
.if_1598_end:
  mov R0, [BP+9]
  jt R0, .if_1599_end
  mov R0, 0x40C90FDB
  mov [BP+10], R0
.if_1599_end:
  mov R0, 0
  mov [BP-6], R0
.for_1600_start:
  mov R0, [BP-6]
  ilt R0, 2
  jf R0, .for_1600_end
  mov R0, [BP-6]
  jf R0, .cond_else_46
  mov R0, [BP+10]
  jmp .cond_end_47
.cond_else_46:
  mov R0, [BP+8]
.cond_end_47:
  mov [BP-5], R0
  mov R0, [BP-5]
  mov R1, 0x00000000
  flt R0, R1
  jf R0, .if_1601_end
  mov R0, [BP-5]
  xor R0, 0x80000000
  mov [BP-5], R0
  mov R0, [BP+2]
  cif R0
  mov R1, [BP-2]
  mov [BP-7], R0
  mov [BP-8], R1
  mov R2, [BP-5]
  mov [SP], R2
  call __function_cosf
  mov R2, R0
  mov R0, [BP-7]
  mov R1, [BP-8]
  fmul R1, R2
  fadd R0, R1
  mov [BP-7], R0
  mov R0, [BP-7]
  mov [SP], R0
  call __function_g_round_s0
  mov [BP-7], R0
  mov R0, [BP+3]
  cif R0
  mov R1, [BP-3]
  mov [BP-8], R0
  mov [BP-9], R1
  mov R2, [BP-5]
  mov [SP], R2
  call __function_sinf
  mov R2, R0
  mov R0, [BP-8]
  mov R1, [BP-9]
  fmul R1, R2
  fsub R0, R1
  mov [BP-8], R0
  mov R0, [BP-8]
  mov [SP], R0
  call __function_g_round_s0
  mov [BP-8], R0
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP-1]
  mov [SP+4], R0
  mov R0, [BP-7]
  mov [SP+2], R0
  mov R0, [BP-8]
  mov [SP+3], R0
  call __function_g_bres_s0
.if_1601_end:
  mov R0, [BP-6]
  jf R0, .if_1602_else
  mov R0, [BP-5]
  mov [BP+10], R0
  jmp .if_1602_end
.if_1602_else:
  mov R0, [BP-5]
  mov [BP+8], R0
.if_1602_end:
.for_1600_continue:
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
  jmp .for_1600_start
.for_1600_end:
  mov R0, [BP+10]
  mov R1, [BP+8]
  fsub R0, R1
  mov [BP-4], R0
  mov R0, [BP-4]
  mov R1, 0x00000000
  flt R0, R1
  jf R0, .if_1603_end
  mov R0, [BP-4]
  mov R1, 0x40C90FDB
  fadd R0, R1
  mov [BP-4], R0
.if_1603_end:
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP-2]
  mov [SP+2], R0
  mov R0, [BP-3]
  mov [SP+3], R0
  mov R0, [BP+8]
  mov [SP+4], R0
  mov R0, [BP-4]
  mov [SP+5], R0
  mov R0, [BP-1]
  mov [SP+6], R0
  call __function_g_curve_s0
  mov R0, [BP+2]
  mov [global_g_lastx_s0], R0
  mov R0, [BP+3]
  mov [global_g_lasty_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_palette:
  push BP
  mov BP, SP
  isub SP, 7
  call __function_g_run_flush_s0
  mov R0, [BP+2]
  jt R0, .if_1548_end
  call __function_g_palette_reset_s0
  call __function_g_repaint_all_s0
  jmp .return
.if_1548_end:
  mov R0, [BP+3]
  ilt R0, 0
  jt R0, .skip_48
  mov R0, [BP+3]
  igt R0, 255
  jf R0, .if_1549_end
.skip_48:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1549_end:
  mov R0, [BP+4]
  ilt R0, 0
  jf R0, .if_1550_else
  mov R0, [BP+4]
  mov [BP-2], R0
  jmp .if_1550_end
.if_1550_else:
  mov R0, [global_g_mode_s0]
  ieq R0, 11
  jt R0, .skip_49
  mov R0, [global_g_mode_s0]
  ieq R0, 12
  jt R0, .skip_49
  mov R0, [global_g_mode_s0]
  ieq R0, 13
  jf R0, .if_1551_else
.skip_49:
  mov R0, [BP+4]
  and R0, 255
  mov [BP-3], R0
  mov R0, [BP+4]
  mov R1, R0
  ilt R1, 0
  imul R1, -1
  xor R0, R1
  shl R0, -8
  xor R0, R1
  and R0, 255
  mov [BP-4], R0
  mov R0, [BP+4]
  mov R1, R0
  ilt R1, 0
  imul R1, -1
  xor R0, R1
  shl R0, -16
  xor R0, R1
  and R0, 255
  mov [BP-5], R0
  mov R0, [BP-3]
  igt R0, 63
  jt R0, .skip_50
  mov R0, [BP-4]
  igt R0, 63
  jt R0, .skip_50
  mov R0, [BP-5]
  igt R0, 63
  jt R0, .skip_50
  mov R0, [BP+4]
  igt R0, 16777215
  jf R0, .if_1552_end
.skip_50:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1552_end:
  mov R0, [BP-3]
  imul R0, 255
  idiv R0, 63
  mov [BP-3], R0
  mov R0, [BP-4]
  imul R0, 255
  idiv R0, 63
  mov [BP-4], R0
  mov R0, [BP-5]
  imul R0, 255
  idiv R0, 63
  mov [BP-5], R0
  jmp .if_1551_end
.if_1551_else:
  mov R0, [BP+4]
  igt R0, 63
  jf R0, .if_1553_end
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1553_end:
  mov R0, [BP+4]
  mov R1, R0
  ilt R1, 0
  imul R1, -1
  xor R0, R1
  shl R0, -2
  xor R0, R1
  and R0, 1
  imul R0, 2
  mov R1, [BP+4]
  mov R2, R1
  ilt R2, 0
  imul R2, -1
  xor R1, R2
  shl R1, -5
  xor R1, R2
  and R1, 1
  iadd R0, R1
  imul R0, 85
  mov [BP-3], R0
  mov R0, [BP+4]
  mov R1, R0
  ilt R1, 0
  imul R1, -1
  xor R0, R1
  shl R0, -1
  xor R0, R1
  and R0, 1
  imul R0, 2
  mov R1, [BP+4]
  mov R2, R1
  ilt R2, 0
  imul R2, -1
  xor R1, R2
  shl R1, -4
  xor R1, R2
  and R1, 1
  iadd R0, R1
  imul R0, 85
  mov [BP-4], R0
  mov R0, [BP+4]
  and R0, 1
  imul R0, 2
  mov R1, [BP+4]
  mov R2, R1
  ilt R2, 0
  imul R2, -1
  xor R1, R2
  shl R1, -3
  xor R1, R2
  and R1, 1
  iadd R0, R1
  imul R0, 85
  mov [BP-5], R0
.if_1551_end:
  mov R0, -16777216
  mov R1, [BP-5]
  shl R1, 16
  or R0, R1
  mov R1, [BP-4]
  shl R1, 8
  or R0, R1
  mov R1, [BP-3]
  or R0, R1
  mov [BP-2], R0
.if_1550_end:
  mov R0, [BP+3]
  mov [SP], R0
  call __function_bas_gcolor
  mov [BP-1], R0
  mov R0, [BP-2]
  mov R1, global_g_pal_s0
  mov R2, [BP+3]
  iadd R1, R2
  mov [R1], R0
  mov R0, 1
  mov R1, global_g_palset_s0
  mov R2, [BP+3]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP+3]
  ilt R0, 16
  jf R0, .if_1554_end
  mov R0, [BP-2]
  mov R1, global_v32term_palette
  mov R2, [BP+3]
  iadd R1, R2
  mov [R1], R0
.if_1554_end:
  mov R0, [BP-2]
  mov R1, [BP-1]
  ieq R0, R1
  jf R0, .if_1555_end
  jmp .return
.if_1555_end:
  mov R0, [BP+3]
  mov R1, [global_bas_bg_s0]
  ieq R0, R1
  jf R0, .if_1556_end
  mov R0, [BP-2]
  mov [global_v32term_paper], R0
.if_1556_end:
  mov R0, [BP+3]
  mov R1, [global_g_clean_s0]
  ieq R0, R1
  jf R0, .if_1557_else
  call __function_g_repaint_all_s0
  jmp .if_1557_end
.if_1557_else:
  mov R0, [BP+3]
  mov [SP], R0
  call __function_g_repaint_s0
  mov R0, 0
  mov [BP-6], R0
.for_1558_start:
  mov R0, [BP-6]
  ilt R0, 1920
  jf R0, .for_1558_end
  mov R0, global_v32term_want
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  and R0, 255
  ine R0, 32
  jf R0, .if_1559_end
  jmp .for_1558_end
.if_1559_end:
.for_1558_continue:
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
  jmp .for_1558_start
.for_1558_end:
  mov R0, [BP-6]
  ilt R0, 1920
  jf R0, .if_1560_end
  call __function_g_text_again_s0
.if_1560_end:
.if_1557_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_paint:
  push BP
  mov BP, SP
  isub SP, 15
  mov R0, [BP+4]
  jt R0, .if_1562_end
  mov R0, [global_bas_gfg_s0]
  mov [BP+5], R0
.if_1562_end:
  mov R0, [BP+6]
  jt R0, .if_1563_end
  mov R0, [BP+5]
  mov [BP+7], R0
.if_1563_end:
  mov R0, [BP+2]
  ilt R0, 0
  jt R0, .skip_51
  mov R0, [BP+3]
  ilt R0, 0
  jt R0, .skip_51
  mov R0, [BP+2]
  mov R1, [global_g_w_s0]
  ige R0, R1
  jt R0, .skip_51
  mov R0, [BP+3]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .if_1564_end
.skip_51:
  jmp .return
.if_1564_end:
  mov R0, [BP+2]
  mov [global_g_stk_s0], R0
  mov R0, [BP+3]
  mov [%eval(global_g_stk_s0+1)], R0
  mov R0, 1
  mov [BP-1], R0
.for_1565_start:
  mov R0, [BP-1]
  igt R0, 0
  jf R0, .for_1565_end
  mov R0, [BP-1]
  mov R1, R0
  isub R1, 1
  mov [BP-1], R1
  mov R0, global_g_stk_s0
  mov R1, [BP-1]
  imul R1, 2
  iadd R0, R1
  mov R0, [R0]
  mov [BP-2], R0
  mov R0, global_g_stk_s0
  mov R1, [BP-1]
  imul R1, 2
  iadd R1, 1
  iadd R0, R1
  mov R0, [R0]
  mov [BP-3], R0
  mov R0, [global_g_fb_s0]
  mov R1, [BP-3]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP-2]
  iadd R1, R2
  iadd R0, R1
  mov R0, [R0]
  mov [BP-10], R0
  mov R0, [BP-10]
  mov R1, [BP+7]
  ieq R0, R1
  jt R0, .skip_52
  mov R0, [BP-10]
  mov R1, [BP+5]
  ieq R0, R1
  jf R0, .if_1566_end
.skip_52:
  jmp .for_1565_continue
.if_1566_end:
  mov R0, [BP-2]
  mov [BP-4], R0
.for_1567_start:
  mov R0, [BP-4]
  igt R0, 0
  jf R0, .for_1567_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-3]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP-4]
  iadd R1, R2
  isub R1, 1
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+7]
  ine R0, R1
  jf R0, .for_1567_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-3]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP-4]
  iadd R1, R2
  isub R1, 1
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+5]
  ine R0, R1
  jf R0, .for_1567_end
  mov R0, [BP-4]
  mov R1, R0
  isub R1, 1
  mov [BP-4], R1
.for_1567_continue:
  jmp .for_1567_start
.for_1567_end:
  mov R0, [BP-2]
  mov [BP-5], R0
.for_1568_start:
  mov R0, [BP-5]
  mov R1, [global_g_w_s0]
  isub R1, 1
  ilt R0, R1
  jf R0, .for_1568_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-3]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP-5]
  iadd R1, R2
  iadd R1, 1
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+7]
  ine R0, R1
  jf R0, .for_1568_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-3]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP-5]
  iadd R1, R2
  iadd R1, 1
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+5]
  ine R0, R1
  jf R0, .for_1568_end
  mov R0, [BP-5]
  mov R1, R0
  iadd R1, 1
  mov [BP-5], R1
.for_1568_continue:
  jmp .for_1568_start
.for_1568_end:
  mov R0, [BP-4]
  mov [SP], R0
  mov R0, [BP-3]
  mov [SP+1], R0
  mov R0, [BP-5]
  mov [SP+2], R0
  mov R0, [BP-3]
  mov [SP+3], R0
  mov R0, [BP+5]
  mov [SP+4], R0
  call __function_g_fill_s0
  mov R0, -1
  mov [BP-9], R0
.for_1569_start:
  mov R0, [BP-9]
  ile R0, 1
  jf R0, .for_1569_end
  mov R0, [BP-3]
  mov R1, [BP-9]
  iadd R0, R1
  mov [BP-6], R0
  mov R0, [BP-6]
  ilt R0, 0
  jt R0, .skip_53
  mov R0, [BP-6]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .if_1570_end
.skip_53:
  jmp .for_1569_continue
.if_1570_end:
  mov R0, 0
  mov [BP-8], R0
  mov R0, [BP-4]
  mov [BP-7], R0
.for_1571_start:
  mov R0, [BP-7]
  mov R1, [BP-5]
  ile R0, R1
  jf R0, .for_1571_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-6]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP-7]
  iadd R1, R2
  iadd R0, R1
  mov R0, [R0]
  mov [BP-10], R0
  mov R0, [BP-10]
  mov R1, [BP+7]
  ine R0, R1
  jf R0, .if_1572_else
  mov R0, [BP-10]
  mov R1, [BP+5]
  ine R0, R1
  jf R0, .if_1572_else
  mov R0, [BP-8]
  jt R0, .if_1573_end
  mov R0, [BP-1]
  ige R0, 4096
  jf R0, .if_1574_end
  mov R0, 7
  mov [SP], R0
  call __function_bas_error
.if_1574_end:
  mov R0, [BP-7]
  mov R1, global_g_stk_s0
  mov R2, [BP-1]
  imul R2, 2
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-6]
  mov R1, global_g_stk_s0
  mov R2, [BP-1]
  imul R2, 2
  iadd R2, 1
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  mov R0, 1
  mov [BP-8], R0
.if_1573_end:
  jmp .if_1572_end
.if_1572_else:
  mov R0, 0
  mov [BP-8], R0
.if_1572_end:
.for_1571_continue:
  mov R0, [BP-7]
  mov R1, R0
  iadd R1, 1
  mov [BP-7], R1
  jmp .for_1571_start
.for_1571_end:
.for_1569_continue:
  mov R0, [BP-9]
  iadd R0, 2
  mov [BP-9], R0
  jmp .for_1569_start
.for_1569_end:
.for_1565_continue:
  jmp .for_1565_start
.for_1565_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_get:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, [BP+6]
  mov R0, [R0]
  mov [BP-4], R0
  mov R0, [BP+2]
  mov R1, [BP+4]
  igt R0, R1
  jf R0, .if_1575_end
  mov R0, [BP+2]
  mov [BP-1], R0
  mov R0, [BP+4]
  mov [BP+2], R0
  mov R0, [BP-1]
  mov [BP+4], R0
.if_1575_end:
  mov R0, [BP+3]
  mov R1, [BP+5]
  igt R0, R1
  jf R0, .if_1576_end
  mov R0, [BP+3]
  mov [BP-1], R0
  mov R0, [BP+5]
  mov [BP+3], R0
  mov R0, [BP-1]
  mov [BP+5], R0
.if_1576_end:
  mov R0, [BP-4]
  jf R0, .skip_54
  mov R0, [BP+4]
  mov R1, [BP+2]
  isub R0, R1
  iadd R0, 1
  mov R1, [BP+5]
  mov R2, [BP+3]
  isub R1, R2
  iadd R1, 1
  imul R0, R1
  iadd R0, 2
  mov R1, [BP+6]
  mov R1, [R1+20]
  igt R0, R1
  jf R0, .if_1577_end
.skip_54:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1577_end:
  mov R0, [BP+4]
  mov R1, [BP+2]
  isub R0, R1
  iadd R0, 1
  mov R1, [BP-4]
  mov R2, R1
  iadd R2, 1
  mov [BP-4], R2
  mov [R1], R0
  mov R0, [BP+5]
  mov R1, [BP+3]
  isub R0, R1
  iadd R0, 1
  mov R1, [BP-4]
  mov R2, R1
  iadd R2, 1
  mov [BP-4], R2
  mov [R1], R0
  mov R0, [BP+3]
  mov [BP-3], R0
.for_1578_start:
  mov R0, [BP-3]
  mov R1, [BP+5]
  ile R0, R1
  jf R0, .for_1578_end
  mov R0, [BP+2]
  mov [BP-2], R0
.for_1579_start:
  mov R0, [BP-2]
  mov R1, [BP+4]
  ile R0, R1
  jf R0, .for_1579_end
  mov R0, [BP-2]
  ilt R0, 0
  jt R0, .skip_57
  mov R0, [BP-3]
  ilt R0, 0
  jt R0, .skip_57
  mov R0, [BP-2]
  mov R1, [global_g_w_s0]
  ige R0, R1
  jt R0, .skip_57
  mov R0, [BP-3]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .cond_else_55
.skip_57:
  mov R0, 0
  jmp .cond_end_56
.cond_else_55:
  mov R0, [global_g_fb_s0]
  mov R1, [BP-3]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP-2]
  iadd R1, R2
  iadd R0, R1
  mov R0, [R0]
.cond_end_56:
  mov R1, [BP-4]
  mov R2, R1
  iadd R2, 1
  mov [BP-4], R2
  mov [R1], R0
.for_1579_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1579_start
.for_1579_end:
.for_1578_continue:
  mov R0, [BP-3]
  mov R1, R0
  iadd R1, 1
  mov [BP-3], R1
  jmp .for_1578_start
.for_1578_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_put:
  push BP
  mov BP, SP
  isub SP, 12
  mov R0, [BP+4]
  mov R0, [R0]
  mov [BP-8], R0
  mov R0, [global_g_mode_s0]
  ieq R0, 13
  jf R0, .cond_else_58
  mov R0, 255
  jmp .cond_end_59
.cond_else_58:
  mov R0, 15
.cond_end_59:
  mov [BP-9], R0
  mov R0, [BP-8]
  jf R0, .skip_60
  mov R0, [BP+4]
  mov R0, [R0+20]
  ilt R0, 2
  jf R0, .if_1580_end
.skip_60:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1580_end:
  mov R0, [BP-8]
  mov R0, [R0]
  mov [BP-3], R0
  mov R0, [BP-8]
  mov R0, [R0+1]
  mov [BP-4], R0
  mov R0, [BP-3]
  ilt R0, 1
  jt R0, .skip_61
  mov R0, [BP-4]
  ilt R0, 1
  jt R0, .skip_61
  mov R0, [BP-3]
  igt R0, 640
  jt R0, .skip_61
  mov R0, [BP-4]
  igt R0, 480
  jt R0, .skip_61
  mov R0, [BP-3]
  mov R1, [BP-4]
  imul R0, R1
  iadd R0, 2
  mov R1, [BP+4]
  mov R1, [R1+20]
  igt R0, R1
  jf R0, .if_1581_end
.skip_61:
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1581_end:
  mov R0, [BP-8]
  iadd R0, 2
  mov [BP-8], R0
  mov R0, 0
  mov [BP-2], R0
.for_1582_start:
  mov R0, [BP-2]
  mov R1, [BP-4]
  ilt R0, R1
  jf R0, .for_1582_end
  mov R0, [BP+3]
  mov R1, [BP-2]
  iadd R0, R1
  mov [BP-7], R0
  mov R0, 0
  mov [BP-1], R0
.for_1583_start:
  mov R0, [BP-1]
  mov R1, [BP-3]
  ilt R0, R1
  jf R0, .for_1583_end
  mov R0, [BP-8]
  mov R1, R0
  iadd R1, 1
  mov [BP-8], R1
  mov R0, [R0]
  mov [BP-5], R0
  mov R0, [BP+2]
  mov R1, [BP-1]
  iadd R0, R1
  mov [BP-6], R0
  mov R0, [BP-6]
  ilt R0, 0
  jt R0, .skip_62
  mov R0, [BP-7]
  ilt R0, 0
  jt R0, .skip_62
  mov R0, [BP-6]
  mov R1, [global_g_w_s0]
  ige R0, R1
  jt R0, .skip_62
  mov R0, [BP-7]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .if_1584_end
.skip_62:
  jmp .for_1583_continue
.if_1584_end:
  mov R0, [BP+5]
  ieq R0, 0
  jf R0, .if_1585_else
  mov R0, [BP-5]
  mov R1, [global_g_fb_s0]
  mov R2, [BP-7]
  mov R3, [global_g_w_s0]
  imul R2, R3
  mov R3, [BP-6]
  iadd R2, R3
  iadd R1, R2
  mov R1, [R1]
  xor R0, R1
  mov [BP-5], R0
  jmp .if_1585_end
.if_1585_else:
  mov R0, [BP+5]
  ieq R0, 2
  jf R0, .if_1586_else
  mov R0, [BP-5]
  ige R0, 0
  jf R0, .cond_else_63
  mov R0, [BP-5]
  mov R1, [BP-9]
  ile R0, R1
  jf R0, .cond_else_63
  mov R0, [BP-5]
  mov R1, [BP-9]
  xor R0, R1
  jmp .cond_end_64
.cond_else_63:
  mov R0, [BP-5]
  xor R0, 16777215
.cond_end_64:
  mov [BP-5], R0
  jmp .if_1586_end
.if_1586_else:
  mov R0, [BP+5]
  ieq R0, 3
  jf R0, .if_1587_else
  mov R0, [BP-5]
  mov R1, [global_g_fb_s0]
  mov R2, [BP-7]
  mov R3, [global_g_w_s0]
  imul R2, R3
  mov R3, [BP-6]
  iadd R2, R3
  iadd R1, R2
  mov R1, [R1]
  or R0, R1
  mov [BP-5], R0
  jmp .if_1587_end
.if_1587_else:
  mov R0, [BP+5]
  ieq R0, 4
  jf R0, .if_1588_end
  mov R0, [BP-5]
  mov R1, [global_g_fb_s0]
  mov R2, [BP-7]
  mov R3, [global_g_w_s0]
  imul R2, R3
  mov R3, [BP-6]
  iadd R2, R3
  iadd R1, R2
  mov R1, [R1]
  and R0, R1
  mov [BP-5], R0
.if_1588_end:
.if_1587_end:
.if_1586_end:
.if_1585_end:
  mov R0, [BP-6]
  mov [SP], R0
  mov R0, [BP-7]
  mov [SP+1], R0
  mov R0, [BP-5]
  mov [SP+2], R0
  call __function_g_plot_s0
.for_1583_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1583_start
.for_1583_end:
.for_1582_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1582_start
.for_1582_end:
  call __function_g_run_flush_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_point:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  ilt R0, 0
  jt R0, .skip_65
  mov R0, [BP+3]
  ilt R0, 0
  jt R0, .skip_65
  mov R0, [BP+2]
  mov R1, [global_g_w_s0]
  ige R0, R1
  jt R0, .skip_65
  mov R0, [BP+3]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .if_1561_end
.skip_65:
  mov R0, -1
  jmp .return
.if_1561_end:
  mov R0, [global_g_fb_s0]
  mov R1, [BP+3]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP+2]
  iadd R1, R2
  iadd R0, R1
  mov R0, [R0]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_play:
  push BP
  mov BP, SP
  isub SP, 11
  mov R0, 0
  mov [BP-1], R0
  mov R0, 0
  mov [BP-6], R0
  call __function_snd_setup_s0
.for_1629_start:
  mov R0, [BP-1]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .for_1629_end
  mov R0, [BP-6]
  jt R0, .for_1629_end
  mov R0, [BP+4]
  mov R1, [BP-1]
  mov R2, R1
  iadd R2, 1
  mov [BP-1], R2
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_snd_upper_s0
  mov [BP-2], R0
  mov R0, [BP-2]
  ieq R0, 32
  jt R0, .skip_66
  mov R0, [BP-2]
  ieq R0, 59
  jt R0, .skip_66
  mov R0, [BP-2]
  ieq R0, 9
  jf R0, .if_1630_end
.skip_66:
  jmp .for_1629_continue
.if_1630_end:
  mov R0, [BP-2]
  ige R0, 65
  jf R0, .if_1631_else
  mov R0, [BP-2]
  ile R0, 71
  jf R0, .if_1631_else
  mov R0, [BP-2]
  ieq R0, 67
  jf R0, .cond_else_67
  mov R0, 0
  jmp .cond_end_68
.cond_else_67:
  mov R0, [BP-2]
  ieq R0, 68
  jf R0, .cond_else_69
  mov R0, 2
  jmp .cond_end_70
.cond_else_69:
  mov R0, [BP-2]
  ieq R0, 69
  jf R0, .cond_else_71
  mov R0, 4
  jmp .cond_end_72
.cond_else_71:
  mov R0, [BP-2]
  ieq R0, 70
  jf R0, .cond_else_73
  mov R0, 5
  jmp .cond_end_74
.cond_else_73:
  mov R0, [BP-2]
  ieq R0, 71
  jf R0, .cond_else_75
  mov R0, 7
  jmp .cond_end_76
.cond_else_75:
  mov R0, [BP-2]
  ieq R0, 65
  jf R0, .cond_else_77
  mov R0, 9
  jmp .cond_end_78
.cond_else_77:
  mov R0, 11
.cond_end_78:
.cond_end_76:
.cond_end_74:
.cond_end_72:
.cond_end_70:
.cond_end_68:
  mov [BP-5], R0
  mov R0, [BP-1]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .if_1632_else
  mov R0, [BP+4]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 35
  jt R0, .skip_79
  mov R0, [BP+4]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 43
  jf R0, .if_1632_else
.skip_79:
  mov R0, [BP-5]
  mov R1, R0
  iadd R1, 1
  mov [BP-5], R1
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .if_1632_end
.if_1632_else:
  mov R0, [BP-1]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .if_1633_end
  mov R0, [BP+4]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 45
  jf R0, .if_1633_end
  mov R0, [BP-5]
  mov R1, R0
  isub R1, 1
  mov [BP-5], R1
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
.if_1633_end:
.if_1632_end:
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_num_s0
  mov [BP-4], R0
  mov R0, [BP-4]
  ilt R0, 0
  jf R0, .if_1634_end
  mov R0, [global_snd_length_s0]
  mov [BP-4], R0
.if_1634_end:
  mov R0, [BP-4]
  ilt R0, 1
  jt R0, .skip_80
  mov R0, [BP-4]
  igt R0, 64
  jf R0, .if_1635_else
.skip_80:
  mov R0, 1
  mov [BP-6], R0
  jmp .if_1635_end
.if_1635_else:
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_dots_s0
  mov [BP-3], R0
  mov R0, [global_snd_octave_s0]
  imul R0, 12
  mov R1, [BP-5]
  iadd R0, R1
  mov [SP], R0
  call __function_snd_hz_s0
  mov [BP-7], R0
  mov R0, [BP-4]
  mov [SP+1], R0
  mov R0, [BP-3]
  mov [SP+2], R0
  mov R0, [BP-7]
  mov [SP], R0
  call __function_snd_note_s0
.if_1635_end:
  jmp .if_1631_end
.if_1631_else:
  mov R0, [BP-2]
  ieq R0, 79
  jf R0, .if_1636_else
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_num_s0
  mov [BP-3], R0
  mov R0, [BP-3]
  ilt R0, 0
  jt R0, .skip_81
  mov R0, [BP-3]
  igt R0, 6
  jf R0, .if_1637_else
.skip_81:
  mov R0, 1
  mov [BP-6], R0
  jmp .if_1637_end
.if_1637_else:
  mov R0, [BP-3]
  mov [global_snd_octave_s0], R0
.if_1637_end:
  jmp .if_1636_end
.if_1636_else:
  mov R0, [BP-2]
  ieq R0, 60
  jf R0, .if_1638_else
  mov R0, [global_snd_octave_s0]
  igt R0, 0
  jf R0, .if_1639_end
  mov R0, [global_snd_octave_s0]
  mov R1, R0
  isub R1, 1
  mov [global_snd_octave_s0], R1
.if_1639_end:
  jmp .if_1638_end
.if_1638_else:
  mov R0, [BP-2]
  ieq R0, 62
  jf R0, .if_1640_else
  mov R0, [global_snd_octave_s0]
  ilt R0, 6
  jf R0, .if_1641_end
  mov R0, [global_snd_octave_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_snd_octave_s0], R1
.if_1641_end:
  jmp .if_1640_end
.if_1640_else:
  mov R0, [BP-2]
  ieq R0, 76
  jf R0, .if_1642_else
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_num_s0
  mov [BP-3], R0
  mov R0, [BP-3]
  ilt R0, 1
  jt R0, .skip_82
  mov R0, [BP-3]
  igt R0, 64
  jf R0, .if_1643_else
.skip_82:
  mov R0, 1
  mov [BP-6], R0
  jmp .if_1643_end
.if_1643_else:
  mov R0, [BP-3]
  mov [global_snd_length_s0], R0
.if_1643_end:
  jmp .if_1642_end
.if_1642_else:
  mov R0, [BP-2]
  ieq R0, 84
  jf R0, .if_1644_else
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_num_s0
  mov [BP-3], R0
  mov R0, [BP-3]
  ilt R0, 32
  jt R0, .skip_83
  mov R0, [BP-3]
  igt R0, 255
  jf R0, .if_1645_else
.skip_83:
  mov R0, 1
  mov [BP-6], R0
  jmp .if_1645_end
.if_1645_else:
  mov R0, [BP-3]
  mov [global_snd_tempo_s0], R0
.if_1645_end:
  jmp .if_1644_end
.if_1644_else:
  mov R0, [BP-2]
  ieq R0, 80
  jf R0, .if_1646_else
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_num_s0
  mov [BP-4], R0
  mov R0, [BP-4]
  ilt R0, 1
  jt R0, .skip_84
  mov R0, [BP-4]
  igt R0, 64
  jf R0, .if_1647_else
.skip_84:
  mov R0, 1
  mov [BP-6], R0
  jmp .if_1647_end
.if_1647_else:
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_dots_s0
  mov [BP-3], R0
  mov R0, 0x00000000
  mov [SP], R0
  mov R0, [BP-4]
  mov [SP+1], R0
  mov R0, [BP-3]
  mov [SP+2], R0
  call __function_snd_note_s0
.if_1647_end:
  jmp .if_1646_end
.if_1646_else:
  mov R0, [BP-2]
  ieq R0, 78
  jf R0, .if_1648_else
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_num_s0
  mov [BP-3], R0
  mov R0, [BP-3]
  ilt R0, 0
  jt R0, .skip_85
  mov R0, [BP-3]
  igt R0, 84
  jf R0, .if_1649_else
.skip_85:
  mov R0, 1
  mov [BP-6], R0
  jmp .if_1649_end
.if_1649_else:
  lea R0, [BP+2]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  lea R0, [BP-1]
  mov [SP+3], R0
  call __function_snd_dots_s0
  mov [BP-4], R0
  mov R0, [BP-3]
  ieq R0, 0
  jf R0, .cond_else_86
  mov R0, 0x00000000
  jmp .cond_end_87
.cond_else_86:
  mov R0, [BP-3]
  isub R0, 1
  mov [SP], R0
  call __function_snd_hz_s0
.cond_end_87:
  mov [BP-7], R0
  mov R0, [global_snd_length_s0]
  mov [SP+1], R0
  mov R0, [BP-4]
  mov [SP+2], R0
  mov R0, [BP-7]
  mov [SP], R0
  call __function_snd_note_s0
.if_1649_end:
  jmp .if_1648_end
.if_1648_else:
  mov R0, [BP-2]
  ieq R0, 77
  jf R0, .if_1650_else
  mov R0, [BP-1]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .cond_else_88
  mov R0, [BP+4]
  mov R1, [BP-1]
  mov R2, R1
  iadd R2, 1
  mov [BP-1], R2
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_snd_upper_s0
  jmp .cond_end_89
.cond_else_88:
  mov R0, 0
.cond_end_89:
  mov [BP-2], R0
  mov R0, [BP-2]
  ieq R0, 78
  jf R0, .if_1651_else
  mov R0, 1
  mov [global_snd_mode_s0], R0
  jmp .if_1651_end
.if_1651_else:
  mov R0, [BP-2]
  ieq R0, 76
  jf R0, .if_1652_else
  mov R0, 2
  mov [global_snd_mode_s0], R0
  jmp .if_1652_end
.if_1652_else:
  mov R0, [BP-2]
  ieq R0, 83
  jf R0, .if_1653_else
  mov R0, 0
  mov [global_snd_mode_s0], R0
  jmp .if_1653_end
.if_1653_else:
  mov R0, [BP-2]
  ieq R0, 70
  jf R0, .if_1654_else
  mov R0, 1
  mov [global_snd_fore_s0], R0
  jmp .if_1654_end
.if_1654_else:
  mov R0, [BP-2]
  ieq R0, 66
  jf R0, .if_1655_else
  mov R0, 0
  mov [global_snd_fore_s0], R0
  jmp .if_1655_end
.if_1655_else:
  mov R0, 1
  mov [BP-6], R0
.if_1655_end:
.if_1654_end:
.if_1653_end:
.if_1652_end:
.if_1651_end:
  jmp .if_1650_end
.if_1650_else:
  mov R0, 1
  mov [BP-6], R0
.if_1650_end:
.if_1648_end:
.if_1646_end:
.if_1644_end:
.if_1642_end:
.if_1640_end:
.if_1638_end:
.if_1636_end:
.if_1631_end:
.for_1629_continue:
  jmp .for_1629_start
.for_1629_end:
  mov R0, [BP-6]
  jf R0, .if_1656_end
  mov R0, 5
  mov [SP], R0
  call __function_bas_error
.if_1656_end:
  mov R0, [global_snd_fore_s0]
  jf R0, .if_1657_end
  call __function_snd_wait_s0
.if_1657_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_main:
  push BP
  mov BP, SP
  isub SP, 268
  mov R0, 0
  mov [BP-1], R0
  mov R0, 0
  mov [BP-66], R0
  mov R0, 0
  mov [BP-74], R0
  mov R0, 0
  mov [BP-75], R0
  mov R0, 0
  mov [BP-76], R0
  mov R0, 0
  mov [BP-77], R0
  mov R0, 0
  mov [BP-78], R0
  mov R0, 0
  mov [BP-86], R0
  mov [BP-85], R0
  mov [BP-84], R0
  mov R0, 0
  mov [BP-86], R0
  mov R0, -1
  mov [SP], R0
  call __function_bas_init
.user_label_14:
.user_label_15:
.user_label_16:
.user_label_17:
.user_label_18:
.user_label_19:
.user_label_20:
.user_label_21:
.user_label_22:
.user_label_23:
.user_label_24:
.user_label_25:
.user_label_26:
.user_label_27:
.user_label_28:
.user_label_29:
.user_label_30:
.user_label_31:
.user_label_32:
.user_label_33:
.user_label_34:
.user_label_35:
.user_label_36:
.user_label_37:
.user_label_38:
.user_label_39:
.user_label_40:
.user_label_41:
.user_label_42:
.user_label_43:
.user_label_44:
.user_label_45:
.user_label_46:
.user_label_47:
.user_label_48:
.user_label_49:
.user_label_50:
.user_label_51:
.user_label_52:
.user_label_53:
.user_label_54:
  mov R0, 0x00000000
  mov [global_gT_s_s0], R0
  mov R0, 0x00000000
  mov [global_gX_s_s0], R0
  mov R0, 0x00000000
  mov [global_gY_s_s0], R0
  mov R0, 0
  mov [global_gPOINTVAL_i_s0], R0
  mov R0, 0
  mov [global_gLOOKX_i_s0], R0
  mov R0, 0
  mov [global_gLOOKY_i_s0], R0
  mov R0, 0
  mov [global_gDIRECTION_i_s0], R0
.user_label_55:
  mov R0, 0
  mov [global_gONSCREEN_i_s0], R0
  mov R0, 0
  mov [global_gIMPACT_i_s0], R0
  mov R0, 0
  mov [global_gSHOTINSUN_i_s0], R0
  mov R0, 0
  mov [global_gNEEDERASE_i_s0], R0
  mov R0, 0
  mov [global_gROT_i_s0], R0
  mov R0, 0
  mov [global_gOLDROT_i_s0], R0
.user_label_56:
  mov R0, 0
  mov [global_gSTARTXPOS_i_s0], R0
  mov R0, 0
  mov [global_gSTARTYPOS_i_s0], R0
  mov R0, 0x00000000
  mov [global_gINITXVEL_s_s0], R0
  mov R0, 0x00000000
  mov [global_gINITYVEL_s_s0], R0
  mov R0, 0x00000000
  mov [global_gOLDX_s_s0], R0
  mov R0, 0x00000000
  mov [global_gOLDY_s_s0], R0
.user_label_57:
  mov R0, 0
  mov [global_gWIND_i_s0], R0
  mov R0, 0x411CCCCD
  mov [global_gGRAVITY_s_s0], R0
  mov R0, 640
  mov [global_gSCRWIDTH_i_s0], R0
  mov R0, 350
  mov [global_gSCRHEIGHT_i_s0], R0
  mov R0, 39
  mov [global_gSUNHT_i_s0], R0
  mov R0, 0
  mov [global_gSUNHIT_i_s0], R0
.user_label_58:
  mov R0, 0x00000000
  mov [global_gRST_s_s0], R0
  mov R0, 0x00000000
  mov [global_gRSNEXT_s_s0], R0
  mov R0, 0x00000000
  mov [global_gRSNOW_s_s0], R0
  mov R0, 0x3F800000
  mov [global_gRESTSCALE_s_s0], R0
  mov R0, 0x00000000
  mov [global_gDBX_s_s0], R0
  mov R0, 0x00000000
  mov [global_gDBY_s_s0], R0
  mov R0, 0
  mov [global_gDBROT_i_s0], R0
  mov R0, 0
  mov [global_gDBDRAW_i_s0], R0
.user_label_59:
.user_label_60:
.user_label_61:
  mov R0, -1
  mov [global_gTRUE_i_s0], R0
  mov R0, 0
  mov [global_gFALSE_i_s0], R0
.user_label_62:
  mov R0, 0
  mov [global_gBACKATTR_i_s0], R0
  mov R0, 1
  mov [global_gOBJECTCOLOR_i_s0], R0
  mov R0, 14
  mov [global_gWINDOWCOLOR_i_s0], R0
  mov R0, 3
  mov [global_gSUNATTR_i_s0], R0
.user_label_63:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gSUNHAPPY_i_s0], R0
  mov R0, [global_gTRUE_i_s0]
  mov [global_gSUNSHOCK_i_s0], R0
.user_label_64:
  mov R0, 1
  mov [global_gRIGHTUP_i_s0], R0
  mov R0, 2
  mov [global_gLEFTUP_i_s0], R0
  mov R0, 3
  mov [global_gARMSDOWN_i_s0], R0
.user_label_65:
  mov R0, 0
  mov [global_gMAXHEIGHT_i_s0], R0
  mov R0, 80
  mov [global_gMAXCOL_i_s0], R0
  mov R0, 25
  mov [global_gGHEIGHT_i_s0], R0
.user_label_66:
.user_label_67:
.user_label_68:
.user_label_69:
  mov R0, global_gGORILLAX_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 1
  mov [SP+4], R0
  mov R0, 2
  mov [SP+5], R0
  call __function_bas_dim
  mov R0, global_gGORILLAY_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 1
  mov [SP+4], R0
  mov R0, 2
  mov [SP+5], R0
  call __function_bas_dim
  mov R0, global_gTOTALWINS_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 1
  mov [SP+4], R0
  mov R0, 2
  mov [SP+5], R0
  call __function_bas_dim
.user_label_70:
  mov R0, global_gBCOORX_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 30
  mov [SP+5], R0
  call __function_bas_dim
  mov R0, global_gBCOORY_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 30
  mov [SP+5], R0
  call __function_bas_dim
.user_label_71:
  mov R0, global_gGORD_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 1000
  mov [SP+5], R0
  call __function_bas_dim
  mov R0, global_gGORL_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 1000
  mov [SP+5], R0
  call __function_bas_dim
  mov R0, global_gGORR_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 1000
  mov [SP+5], R0
  call __function_bas_dim
.user_label_72:
  mov R0, global_gBANL_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 100
  mov [SP+5], R0
  call __function_bas_dim
  mov R0, global_gBANR_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 100
  mov [SP+5], R0
  call __function_bas_dim
  mov R0, global_gBANU_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 100
  mov [SP+5], R0
  call __function_bas_dim
  mov R0, global_gBAND_iA_s0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 100
  mov [SP+5], R0
  call __function_bas_dim
.user_label_73:
.user_label_74:
.do_75_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_76_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_76_end:
  mov R0, 1
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_75_continue:
.do_75_end:
  jmp .user_label_110
.user_label_77:
.user_label_78:
.do_79_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_80_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_80_end:
  mov R0, 2
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_79_continue:
.do_79_end:
  jmp .user_label_188
.user_label_81:
.user_label_82:
.do_83_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_84_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_84_end:
  mov R0, 3
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_83_continue:
.do_83_end:
  jmp .user_label_269
.user_label_85:
.user_label_86:
.do_87_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_88_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_88_end:
  mov R0, 4
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_87_continue:
.do_87_end:
  jmp .user_label_304
.user_label_89:
.user_label_90:
.do_91_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_92_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_92_end:
  mov R0, 5
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_91_continue:
.do_91_end:
  jmp .user_label_657
.user_label_93:
.user_label_94:
  mov R0, 1
  mov [SP], R0
  mov R0, 11
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 24
  mov [SP+3], R0
  call __function_bas_locate
.user_label_95:
  mov R0, 1
  mov [SP], R0
  mov R0, 5
  mov [SP+1], R0
  mov R0, 0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function_bas_color
.user_label_96:
  mov R0, 29
  mov [BP-98], R0
  mov R0, 0
  mov [BP-97], R0
  mov R0, __literal_string_1
  mov [BP-96], R0
  lea R0, [BP-98]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pnl
.user_label_97:
  mov R0, 1
  mov [SP], R0
  mov R0, 7
  mov [SP+1], R0
  mov R0, 0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function_bas_color
.user_label_98:
  mov R0, global_gAGAINKEY_S_s0
  mov [SP], R0
  mov R0, 0
  mov [BP-101], R0
  mov R0, 0
  mov [BP-100], R0
  mov R0, __literal_string_0
  mov [BP-99], R0
  lea R0, [BP-101]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_99:
.for_100_start:
.user_label_101:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-104]
  mov [SP], R0
  call __function_bas_inkey
  lea R0, [BP-104]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  lea R0, [BP-107]
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_lcase
  lea R0, [BP-107]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gAGAINKEY_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_102:
  mov R0, global_gAGAINKEY_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [BP-110], R0
  mov R0, 0
  mov [BP-109], R0
  mov R0, __literal_string_2
  mov [BP-108], R0
  lea R0, [BP-110]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jt R0, .skip_90
  mov R0, global_gAGAINKEY_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [BP-113], R0
  mov R0, 0
  mov [BP-112], R0
  mov R0, __literal_string_3
  mov [BP-111], R0
  lea R0, [BP-113]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_103_end
.skip_90:
  jmp .for_100_end
.if_103_end:
.for_100_continue:
  jmp .for_100_start
.for_100_end:
.user_label_104:
.user_label_105:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_106:
  mov R0, global_gAGAINKEY_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [BP-104], R0
  mov R0, 0
  mov [BP-103], R0
  mov R0, __literal_string_2
  mov [BP-102], R0
  lea R0, [BP-104]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_107_end
  jmp .user_label_82
.if_107_end:
.user_label_108:
  call __function_bas_end
.user_label_109:
.user_label_110:
.user_label_111:
  mov R0, 0x40800000
  mov [BP-252], R0
  mov R1, 0x3F800000
  mov [SP], R1
  call __function_atanf
  mov R1, R0
  mov R0, [BP-252]
  fmul R0, R1
  mov [global_gPI_s_s0], R0
.user_label_112:
  mov R0, 640
  mov [global_gSCRWIDTH_i_s0], R0
.user_label_113:
  mov R0, 350
  mov [global_gSCRHEIGHT_i_s0], R0
.user_label_114:
  mov R0, 25
  mov [global_gGHEIGHT_i_s0], R0
.user_label_115:
  mov R0, 39
  mov [global_gSUNHT_i_s0], R0
.user_label_116:
  mov R0, 9
  mov [SP], R0
  call __function_bas_screen
.user_label_117:
  mov R0, global_gSPROWS_S_s0
  mov [SP], R0
  mov R0, 48
  mov [BP-107], R0
  mov R0, 0
  mov [BP-106], R0
  mov R0, __literal_string_4
  mov [BP-105], R0
  lea R0, [BP-107]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_118:
.do_119_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_120_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_120_end:
  mov R0, 6
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_119_continue:
.do_119_end:
  jmp .user_label_144
.user_label_121:
.user_label_122:
  mov R0, 0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 5
  mov [SP+2], R0
  mov R0, 6
  mov [SP+3], R0
  mov R0, global_gBANL_iA_s0
  mov [SP+4], R0
  call __function_bas_get
.user_label_123:
  mov R0, global_gSPROWS_S_s0
  mov [SP], R0
  mov R0, 48
  mov [BP-110], R0
  mov R0, 0
  mov [BP-109], R0
  mov R0, __literal_string_5
  mov [BP-108], R0
  lea R0, [BP-110]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_124:
.do_125_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_126_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_126_end:
  mov R0, 7
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_125_continue:
.do_125_end:
  jmp .user_label_144
.user_label_127:
.user_label_128:
  mov R0, 0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 5
  mov [SP+2], R0
  mov R0, 6
  mov [SP+3], R0
  mov R0, global_gBANR_iA_s0
  mov [SP+4], R0
  call __function_bas_get
.user_label_129:
  mov R0, global_gSPROWS_S_s0
  mov [SP], R0
  mov R0, 39
  mov [BP-113], R0
  mov R0, 0
  mov [BP-112], R0
  mov R0, __literal_string_6
  mov [BP-111], R0
  lea R0, [BP-113]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_130:
.do_131_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_132_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_132_end:
  mov R0, 8
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_131_continue:
.do_131_end:
  jmp .user_label_144
.user_label_133:
.user_label_134:
  mov R0, 0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 8
  mov [SP+2], R0
  mov R0, 3
  mov [SP+3], R0
  mov R0, global_gBANU_iA_s0
  mov [SP+4], R0
  call __function_bas_get
.user_label_135:
  mov R0, global_gSPROWS_S_s0
  mov [SP], R0
  mov R0, 39
  mov [BP-116], R0
  mov R0, 0
  mov [BP-115], R0
  mov R0, __literal_string_7
  mov [BP-114], R0
  lea R0, [BP-116]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_136:
.do_137_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_138_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_138_end:
  mov R0, 9
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_137_continue:
.do_137_end:
  jmp .user_label_144
.user_label_139:
.user_label_140:
  mov R0, 0
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 8
  mov [SP+2], R0
  mov R0, 3
  mov [SP+3], R0
  mov R0, global_gBAND_iA_s0
  mov [SP+4], R0
  call __function_bas_get
.user_label_141:
  mov R0, 1
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 0
  mov [SP+2], R0
  mov R0, 9
  mov [SP+3], R0
  mov R0, 7
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gBACKATTR_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_142:
  jmp .user_label_1046
.user_label_143:
.user_label_144:
.user_label_145:
.user_label_146:
  mov R0, 1
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 0
  mov [SP+2], R0
  mov R0, 9
  mov [SP+3], R0
  mov R0, 7
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gBACKATTR_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_147:
  mov R0, 0
  mov [global_gSPX_i_s0], R0
.user_label_148:
  mov R0, 0
  mov [global_gSPY_i_s0], R0
.user_label_149:
  mov R0, 1
  mov [global_gSPI_i_s0], R0
  mov R0, global_gSPROWS_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_len
  mov [BP-67], R0
.for_150_start:
  mov R0, [global_gSPI_i_s0]
  mov R1, [BP-67]
  ile R0, R1
  jf R0, .for_150_end
.user_label_151:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-119]
  mov [SP], R0
  mov R0, global_gSPROWS_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, [global_gSPI_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  call __function_bas_mid
  lea R0, [BP-119]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gSPC_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_152:
  mov R0, global_gSPC_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [BP-122], R0
  mov R0, 0
  mov [BP-121], R0
  mov R0, __literal_string_8
  mov [BP-120], R0
  lea R0, [BP-122]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_153_else
.user_label_154:
  mov R0, [global_gSPY_i_s0]
  iadd R0, 1
  mov [global_gSPY_i_s0], R0
.user_label_155:
  mov R0, 0
  mov [global_gSPX_i_s0], R0
.user_label_156:
  jmp .if_153_end
.if_153_else:
.user_label_157:
  mov R0, global_gSPC_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [BP-125], R0
  mov R0, 0
  mov [BP-124], R0
  mov R0, __literal_string_9
  mov [BP-123], R0
  lea R0, [BP-125]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_158_end
  mov R0, [global_gSPX_i_s0]
  mov [SP], R0
  mov R0, [global_gSPY_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 14
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  call __function_bas_pset
.if_158_end:
.user_label_159:
  mov R0, [global_gSPX_i_s0]
  iadd R0, 1
  mov [global_gSPX_i_s0], R0
.user_label_160:
.if_153_end:
.user_label_161:
.for_150_continue:
  mov R0, [global_gSPI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gSPI_i_s0], R1
  jmp .for_150_start
.for_150_end:
.user_label_162:
.user_label_163:
  jmp .user_label_1046
.user_label_164:
.user_label_165:
.user_label_166:
  mov R0, [global_gMAXCOL_i_s0]
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  call __function_bas_idiv
  mov [BP-252], R0
  mov [BP-253], R0
  mov R1, global_gCTTEXT_S_s0
  mov R2, [R1+0]
  mov [SP+0], R2
  mov R2, [R1+1]
  mov [SP+1], R2
  mov R2, [R1+2]
  mov [SP+2], R2
  call __function_bas_len
  mov R1, R0
  mov R0, [BP-253]
  iadd R1, 1
  mov [BP-253], R1
  mov R1, 2
  mov [SP+1], R1
  mov R1, [BP-253]
  mov [SP], R1
  call __function_bas_idiv
  mov R1, R0
  mov R0, [BP-252]
  isub R0, R1
  mov [global_gCTCOL_i_s0], R0
.user_label_167:
  mov R0, [global_gCTCOL_i_s0]
  ilt R0, 1
  jf R0, .if_168_end
  mov R0, 1
  mov [global_gCTCOL_i_s0], R0
.if_168_end:
.user_label_169:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gCTROW_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, [global_gCTCOL_i_s0]
  mov [SP+3], R0
  call __function_bas_locate
.user_label_170:
  mov R0, global_gCTTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_171:
  jmp .user_label_1046
.user_label_172:
.user_label_173:
.user_label_174:
.user_label_175:
.user_label_176:
.user_label_177:
.user_label_178:
  call __function_bas_timer
  mov [global_gRSNOW_s_s0], R0
.user_label_179:
  mov R0, [global_gRSNOW_s_s0]
  mov R1, [global_gRSNEXT_s_s0]
  fsub R0, R1
  mov R1, 0x3DCCCCCD
  fgt R0, R1
  jf R0, .if_180_end
  mov R0, [global_gRSNOW_s_s0]
  mov [global_gRSNEXT_s_s0], R0
.if_180_end:
.user_label_181:
  mov R0, [global_gRSNEXT_s_s0]
  mov R1, [global_gRST_s_s0]
  mov R2, [global_gRESTSCALE_s_s0]
  fmul R1, R2
  fadd R0, R1
  mov [global_gRSNEXT_s_s0], R0
.user_label_182:
.for_183_start:
  call __function_bas_timer
  mov R1, [global_gRSNEXT_s_s0]
  flt R0, R1
  jf R0, .for_183_end
.user_label_184:
.for_183_continue:
  jmp .for_183_start
.for_183_end:
.user_label_185:
.user_label_186:
  jmp .user_label_1046
.user_label_187:
.user_label_188:
.user_label_189:
  mov R0, 0
  mov [SP], R0
  call __function_bas_screen
.user_label_190:
  mov R0, 1
  mov [SP], R0
  mov R0, 15
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function_bas_color
.user_label_191:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_192:
  mov R0, 4
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 30
  mov [BP-119], R0
  mov R0, 0
  mov [BP-118], R0
  mov R0, __literal_string_10
  mov [BP-117], R0
  lea R0, [BP-119]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_193_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_194_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_194_end:
  mov R0, 10
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_193_continue:
.do_193_end:
  jmp .user_label_165
.user_label_195:
.user_label_196:
  mov R0, 1
  mov [SP], R0
  mov R0, 7
  mov [SP+1], R0
  mov R0, 0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function_bas_color
.user_label_197:
  mov R0, 6
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 34
  mov [BP-122], R0
  mov R0, 0
  mov [BP-121], R0
  mov R0, __literal_string_11
  mov [BP-120], R0
  lea R0, [BP-122]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_198_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_199_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_199_end:
  mov R0, 11
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_198_continue:
.do_198_end:
  jmp .user_label_165
.user_label_200:
.user_label_201:
  mov R0, 8
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 55
  mov [BP-125], R0
  mov R0, 0
  mov [BP-124], R0
  mov R0, __literal_string_12
  mov [BP-123], R0
  lea R0, [BP-125]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_202_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_203_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_203_end:
  mov R0, 12
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_202_continue:
.do_202_end:
  jmp .user_label_165
.user_label_204:
.user_label_205:
  mov R0, 9
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 59
  mov [BP-128], R0
  mov R0, 0
  mov [BP-127], R0
  mov R0, __literal_string_13
  mov [BP-126], R0
  lea R0, [BP-128]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_206_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_207_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_207_end:
  mov R0, 13
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_206_continue:
.do_206_end:
  jmp .user_label_165
.user_label_208:
.user_label_209:
  mov R0, 10
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 55
  mov [BP-131], R0
  mov R0, 0
  mov [BP-130], R0
  mov R0, __literal_string_14
  mov [BP-129], R0
  lea R0, [BP-131]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_210_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_211_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_211_end:
  mov R0, 14
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_210_continue:
.do_210_end:
  jmp .user_label_165
.user_label_212:
.user_label_213:
  mov R0, 11
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 60
  mov [BP-134], R0
  mov R0, 0
  mov [BP-133], R0
  mov R0, __literal_string_15
  mov [BP-132], R0
  lea R0, [BP-134]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_214_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_215_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_215_end:
  mov R0, 15
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_214_continue:
.do_214_end:
  jmp .user_label_165
.user_label_216:
.user_label_217:
  mov R0, 12
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 58
  mov [BP-137], R0
  mov R0, 0
  mov [BP-136], R0
  mov R0, __literal_string_16
  mov [BP-135], R0
  lea R0, [BP-137]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_218_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_219_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_219_end:
  mov R0, 16
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_218_continue:
.do_218_end:
  jmp .user_label_165
.user_label_220:
.user_label_221:
  mov R0, 24
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 25
  mov [BP-140], R0
  mov R0, 0
  mov [BP-139], R0
  mov R0, __literal_string_17
  mov [BP-138], R0
  lea R0, [BP-140]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_222_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_223_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_223_end:
  mov R0, 17
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_222_continue:
.do_222_end:
  jmp .user_label_165
.user_label_224:
.user_label_225:
  mov R0, 21
  mov [BP-143], R0
  mov R0, 0
  mov [BP-142], R0
  mov R0, __literal_string_18
  mov [BP-141], R0
  lea R0, [BP-143]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_226:
.do_227_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_228_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_228_end:
  mov R0, 18
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_227_continue:
.do_227_end:
  jmp .user_label_232
.user_label_229:
.user_label_230:
  jmp .user_label_1046
.user_label_231:
.user_label_232:
.user_label_233:
  mov R0, 1
  mov [SP], R0
  mov R0, 4
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function_bas_color
.user_label_234:
  mov R0, global_gSKA_S_s0
  mov [SP], R0
  mov R0, 85
  mov [BP-146], R0
  mov R0, 0
  mov [BP-145], R0
  mov R0, __literal_string_19
  mov [BP-144], R0
  lea R0, [BP-146]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_235:
.for_236_start:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-149]
  mov [SP], R0
  call __function_bas_inkey
  lea R0, [BP-149]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, 0
  mov [BP-152], R0
  mov R0, 0
  mov [BP-151], R0
  mov R0, __literal_string_0
  mov [BP-150], R0
  lea R0, [BP-152]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_scmp
  ine R0, 0
  jf R0, .for_236_end
.user_label_237:
.for_236_continue:
  jmp .for_236_start
.for_236_end:
.user_label_238:
.for_239_start:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-155]
  mov [SP], R0
  call __function_bas_inkey
  lea R0, [BP-155]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, 0
  mov [BP-158], R0
  mov R0, 0
  mov [BP-157], R0
  mov R0, __literal_string_0
  mov [BP-156], R0
  lea R0, [BP-158]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .for_239_end
.user_label_240:
  mov R0, 1
  mov [global_gSKA_i_s0], R0
  mov R0, 5
  mov [BP-68], R0
.for_241_start:
  mov R0, [global_gSKA_i_s0]
  mov R1, [BP-68]
  ile R0, R1
  jf R0, .for_241_end
.user_label_242:
  mov R0, 1
  mov [SP], R0
  mov R0, 1
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_locate
.user_label_243:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-161]
  mov [SP], R0
  mov R0, global_gSKA_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, [global_gSKA_i_s0]
  mov [SP+4], R0
  mov R0, 80
  mov [SP+5], R0
  call __function_bas_mid
  lea R0, [BP-161]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_ps
  call __function_bas_pend
.user_label_244:
  mov R0, 1
  mov [SP], R0
  mov R0, 22
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_locate
.user_label_245:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-164]
  mov [SP], R0
  mov R0, global_gSKA_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, 6
  mov R1, [global_gSKA_i_s0]
  isub R0, R1
  mov [SP+4], R0
  mov R0, 80
  mov [SP+5], R0
  call __function_bas_mid
  lea R0, [BP-164]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_ps
  call __function_bas_pend
.user_label_246:
  mov R0, 2
  mov [global_gSKB_i_s0], R0
  mov R0, 21
  mov [BP-69], R0
.for_247_start:
  mov R0, [global_gSKB_i_s0]
  mov R1, [BP-69]
  ile R0, R1
  jf R0, .for_247_end
.user_label_248:
  mov R0, [global_gSKA_i_s0]
  mov R1, [global_gSKB_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, 5
  mov [SP+1], R0
  call __function_bas_mod
  mov [global_gSKC_i_s0], R0
.user_label_249:
  mov R0, [global_gSKC_i_s0]
  ieq R0, 1
  jf R0, .if_250_else
.user_label_251:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSKB_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 80
  mov [SP+3], R0
  call __function_bas_locate
.user_label_252:
  mov R0, 1
  mov [BP-167], R0
  mov R0, 0
  mov [BP-166], R0
  mov R0, __literal_string_20
  mov [BP-165], R0
  lea R0, [BP-167]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_253:
  mov R0, 1
  mov [SP], R0
  mov R0, 23
  mov R1, [global_gSKB_i_s0]
  isub R0, R1
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_locate
.user_label_254:
  mov R0, 1
  mov [BP-170], R0
  mov R0, 0
  mov [BP-169], R0
  mov R0, __literal_string_20
  mov [BP-168], R0
  lea R0, [BP-170]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_255:
  jmp .if_250_end
.if_250_else:
.user_label_256:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSKB_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 80
  mov [SP+3], R0
  call __function_bas_locate
.user_label_257:
  mov R0, 1
  mov [BP-167], R0
  mov R0, 0
  mov [BP-166], R0
  mov R0, __literal_string_21
  mov [BP-165], R0
  lea R0, [BP-167]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_258:
  mov R0, 1
  mov [SP], R0
  mov R0, 23
  mov R1, [global_gSKB_i_s0]
  isub R0, R1
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_locate
.user_label_259:
  mov R0, 1
  mov [BP-170], R0
  mov R0, 0
  mov [BP-169], R0
  mov R0, __literal_string_21
  mov [BP-168], R0
  lea R0, [BP-170]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_260:
.if_250_end:
.user_label_261:
.for_247_continue:
  mov R0, [global_gSKB_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gSKB_i_s0], R1
  jmp .for_247_start
.for_247_end:
.user_label_262:
.user_label_263:
  call __function_bas_vsync
  call __function_bas_vsync
  call __function_bas_vsync
.user_label_264:
.for_241_continue:
  mov R0, [global_gSKA_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gSKA_i_s0], R1
  jmp .for_241_start
.for_241_end:
.user_label_265:
.user_label_266:
.for_239_continue:
  jmp .for_239_start
.for_239_end:
.user_label_267:
  jmp .user_label_1046
.user_label_268:
.user_label_269:
.user_label_270:
  mov R0, 1
  mov [SP], R0
  mov R0, 7
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function_bas_color
.user_label_271:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_272:
  mov R0, 1
  mov [SP], R0
  mov R0, 8
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 15
  mov [SP+3], R0
  call __function_bas_locate
.user_label_273:
  mov R0, 41
  mov [BP-161], R0
  mov R0, 0
  mov [BP-160], R0
  mov R0, __literal_string_22
  mov [BP-159], R0
  lea R0, [BP-161]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [SP+3], R0
  mov R0, 1
  mov [SP+4], R0
  mov R0, __literal_string_23
  mov [SP+5], R0
  call __function_bas_input
  lea R0, [BP-164]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  call __function_bas_in_s
  lea R0, [BP-164]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gPLAYER1_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_274:
  mov R0, global_gPLAYER1_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 0
  mov [BP-167], R0
  mov R0, 0
  mov [BP-166], R0
  mov R0, __literal_string_0
  mov [BP-165], R0
  lea R0, [BP-167]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_275_else
  mov R0, global_gPLAYER1_S_s0
  mov [SP], R0
  mov R0, 8
  mov [BP-170], R0
  mov R0, 0
  mov [BP-169], R0
  mov R0, __literal_string_24
  mov [BP-168], R0
  lea R0, [BP-170]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
  jmp .if_275_end
.if_275_else:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-170]
  mov [SP], R0
  mov R0, global_gPLAYER1_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, 10
  mov [SP+4], R0
  call __function_bas_left
  lea R0, [BP-170]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gPLAYER1_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.if_275_end:
.user_label_276:
  mov R0, 1
  mov [SP], R0
  mov R0, 10
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 15
  mov [SP+3], R0
  call __function_bas_locate
.user_label_277:
  mov R0, 41
  mov [BP-170], R0
  mov R0, 0
  mov [BP-169], R0
  mov R0, __literal_string_25
  mov [BP-168], R0
  lea R0, [BP-170]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [SP+3], R0
  mov R0, 1
  mov [SP+4], R0
  mov R0, __literal_string_23
  mov [SP+5], R0
  call __function_bas_input
  lea R0, [BP-173]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  call __function_bas_in_s
  lea R0, [BP-173]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gPLAYER2_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_278:
  mov R0, global_gPLAYER2_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 0
  mov [BP-176], R0
  mov R0, 0
  mov [BP-175], R0
  mov R0, __literal_string_0
  mov [BP-174], R0
  lea R0, [BP-176]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_279_else
  mov R0, global_gPLAYER2_S_s0
  mov [SP], R0
  mov R0, 8
  mov [BP-179], R0
  mov R0, 0
  mov [BP-178], R0
  mov R0, __literal_string_26
  mov [BP-177], R0
  lea R0, [BP-179]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
  jmp .if_279_end
.if_279_else:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-179]
  mov [SP], R0
  mov R0, global_gPLAYER2_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, 10
  mov [SP+4], R0
  call __function_bas_left
  lea R0, [BP-179]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gPLAYER2_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.if_279_end:
.user_label_280:
.for_281_start:
.user_label_282:
  mov R0, 1
  mov [SP], R0
  mov R0, 12
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 56
  mov [SP+3], R0
  call __function_bas_locate
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-179]
  mov [SP], R0
  mov R0, 25
  mov [SP+1], R0
  call __function_bas_space
  lea R0, [BP-179]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_ps
  call __function_bas_pend
.user_label_283:
  mov R0, 1
  mov [SP], R0
  mov R0, 12
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 13
  mov [SP+3], R0
  call __function_bas_locate
.user_label_284:
  mov R0, 43
  mov [BP-182], R0
  mov R0, 0
  mov [BP-181], R0
  mov R0, __literal_string_27
  mov [BP-180], R0
  lea R0, [BP-182]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, __literal_string_23
  mov [SP+5], R0
  call __function_bas_input
  lea R0, [BP-185]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  call __function_bas_in_s
  lea R0, [BP-185]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gGIGAME_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_285:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-188]
  mov [SP], R0
  mov R0, global_gGIGAME_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, 2
  mov [SP+4], R0
  call __function_bas_left
  lea R0, [BP-188]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_val
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gNUMGAMES_i_s0], R0
.user_label_286:
  mov R0, [global_gNUMGAMES_i_s0]
  igt R0, 0
  imul R0, -1
  mov [BP-252], R0
  mov R1, global_gGIGAME_S_s0
  mov R2, [R1+0]
  mov [SP+0], R2
  mov R2, [R1+1]
  mov [SP+1], R2
  mov R2, [R1+2]
  mov [SP+2], R2
  call __function_bas_len
  mov R1, R0
  mov R0, [BP-252]
  ilt R1, 3
  imul R1, -1
  and R0, R1
  mov [BP-252], R0
  mov R1, global_gGIGAME_S_s0
  mov R2, [R1+0]
  mov [SP+0], R2
  mov R2, [R1+1]
  mov [SP+1], R2
  mov R2, [R1+2]
  mov [SP+2], R2
  call __function_bas_len
  mov R1, R0
  mov R0, [BP-252]
  ieq R1, 0
  imul R1, -1
  or R0, R1
  jf R0, .if_287_end
  jmp .for_281_end
.if_287_end:
.for_281_continue:
  jmp .for_281_start
.for_281_end:
.user_label_288:
.user_label_289:
  mov R0, [global_gNUMGAMES_i_s0]
  ieq R0, 0
  jf R0, .if_290_end
  mov R0, 3
  mov [global_gNUMGAMES_i_s0], R0
.if_290_end:
.user_label_291:
.for_292_start:
.user_label_293:
  mov R0, 1
  mov [SP], R0
  mov R0, 14
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 53
  mov [SP+3], R0
  call __function_bas_locate
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-179]
  mov [SP], R0
  mov R0, 28
  mov [SP+1], R0
  call __function_bas_space
  lea R0, [BP-179]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_ps
  call __function_bas_pend
.user_label_294:
  mov R0, 1
  mov [SP], R0
  mov R0, 14
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 17
  mov [SP+3], R0
  call __function_bas_locate
.user_label_295:
  mov R0, 35
  mov [BP-182], R0
  mov R0, 0
  mov [BP-181], R0
  mov R0, __literal_string_28
  mov [BP-180], R0
  lea R0, [BP-182]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, __literal_string_23
  mov [SP+5], R0
  call __function_bas_input
  lea R0, [BP-185]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  call __function_bas_in_s
  lea R0, [BP-185]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gGIGRAV_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_296:
  mov R0, global_gGIGRAV_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_val
  mov [global_gGRAVITY_s_s0], R0
.user_label_297:
  mov R0, [global_gGRAVITY_s_s0]
  mov R1, 0x00000000
  fgt R0, R1
  jt R0, .skip_91
  mov R0, global_gGIGRAV_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_len
  ieq R0, 0
  jf R0, .if_298_end
.skip_91:
  jmp .for_292_end
.if_298_end:
.for_292_continue:
  jmp .for_292_start
.for_292_end:
.user_label_299:
.user_label_300:
  mov R0, [global_gGRAVITY_s_s0]
  mov R1, 0x00000000
  feq R0, R1
  jf R0, .if_301_end
  mov R0, 0x411CCCCD
  mov [global_gGRAVITY_s_s0], R0
.if_301_end:
.user_label_302:
  jmp .user_label_1046
.user_label_303:
.user_label_304:
.user_label_305:
.user_label_306:
  mov R0, 1
  mov [SP], R0
  mov R0, 16
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 34
  mov [SP+3], R0
  call __function_bas_locate
  mov R0, 14
  mov [BP-179], R0
  mov R0, 0
  mov [BP-178], R0
  mov R0, __literal_string_29
  mov [BP-177], R0
  lea R0, [BP-179]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pnl
.user_label_307:
  mov R0, 1
  mov [SP], R0
  mov R0, 18
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 34
  mov [SP+3], R0
  call __function_bas_locate
  mov R0, 14
  mov [BP-182], R0
  mov R0, 0
  mov [BP-181], R0
  mov R0, __literal_string_30
  mov [BP-180], R0
  lea R0, [BP-182]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pnl
.user_label_308:
  mov R0, 1
  mov [SP], R0
  mov R0, 19
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 34
  mov [SP+3], R0
  call __function_bas_locate
  mov R0, 13
  mov [BP-185], R0
  mov R0, 0
  mov [BP-184], R0
  mov R0, __literal_string_31
  mov [BP-183], R0
  lea R0, [BP-185]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pnl
.user_label_309:
  mov R0, 1
  mov [SP], R0
  mov R0, 21
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 35
  mov [SP+3], R0
  call __function_bas_locate
  mov R0, 12
  mov [BP-188], R0
  mov R0, 0
  mov [BP-187], R0
  mov R0, __literal_string_32
  mov [BP-186], R0
  lea R0, [BP-188]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pnl
.user_label_310:
  mov R0, global_gGRCHAR_S_s0
  mov [SP], R0
  mov R0, 0
  mov [BP-191], R0
  mov R0, 0
  mov [BP-190], R0
  mov R0, __literal_string_0
  mov [BP-189], R0
  lea R0, [BP-191]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_311:
.for_312_start:
  mov R0, global_gGRCHAR_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 0
  mov [BP-194], R0
  mov R0, 0
  mov [BP-193], R0
  mov R0, __literal_string_0
  mov [BP-192], R0
  lea R0, [BP-194]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .for_312_end
.user_label_313:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-197]
  mov [SP], R0
  call __function_bas_inkey
  lea R0, [BP-197]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gGRCHAR_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_314:
.for_312_continue:
  jmp .for_312_start
.for_312_end:
.user_label_315:
  mov R0, 278
  mov [global_gGRX_i_s0], R0
.user_label_316:
  mov R0, 175
  mov [global_gGRY_i_s0], R0
.user_label_317:
  mov R0, 9
  mov [SP], R0
  call __function_bas_screen
.user_label_318:
.do_319_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_320_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_320_end:
  mov R0, 19
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_319_continue:
.do_319_end:
  jmp .user_label_408
.user_label_321:
.user_label_322:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+1], R0
  mov R0, [global_gBACKCOLOR_i_s0]
  mov [SP+2], R0
  call __function_bas_palette
.user_label_323:
  mov R0, [global_gGRX_i_s0]
  mov [global_gDGX_i_s0], R0
  mov R0, [global_gGRY_i_s0]
  mov [global_gDGY_i_s0], R0
  mov R0, [global_gARMSDOWN_i_s0]
  mov [global_gDGARMS_i_s0], R0
.do_324_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_325_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_325_end:
  mov R0, 20
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_324_continue:
.do_324_end:
  jmp .user_label_421
.user_label_326:
.user_label_327:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_328:
  mov R0, [global_gGRX_i_s0]
  mov [global_gDGX_i_s0], R0
  mov R0, [global_gGRY_i_s0]
  mov [global_gDGY_i_s0], R0
  mov R0, [global_gLEFTUP_i_s0]
  mov [global_gDGARMS_i_s0], R0
.do_329_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_330_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_330_end:
  mov R0, 21
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_329_continue:
.do_329_end:
  jmp .user_label_421
.user_label_331:
.user_label_332:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_333:
  mov R0, [global_gGRX_i_s0]
  mov [global_gDGX_i_s0], R0
  mov R0, [global_gGRY_i_s0]
  mov [global_gDGY_i_s0], R0
  mov R0, [global_gRIGHTUP_i_s0]
  mov [global_gDGARMS_i_s0], R0
.do_334_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_335_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_335_end:
  mov R0, 22
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_334_continue:
.do_334_end:
  jmp .user_label_421
.user_label_336:
.user_label_337:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_338:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+1], R0
  mov R0, 46
  mov [SP+2], R0
  call __function_bas_palette
.user_label_339:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-197]
  mov [SP], R0
  mov R0, global_gGRCHAR_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_ucase
  lea R0, [BP-197]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, 1
  mov [BP-200], R0
  mov R0, 0
  mov [BP-199], R0
  mov R0, __literal_string_33
  mov [BP-198], R0
  lea R0, [BP-200]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_340_end
.user_label_341:
  mov R0, 2
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 29
  mov [BP-203], R0
  mov R0, 0
  mov [BP-202], R0
  mov R0, __literal_string_34
  mov [BP-201], R0
  lea R0, [BP-203]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_342_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_343_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_343_end:
  mov R0, 23
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_342_continue:
.do_342_end:
  jmp .user_label_165
.user_label_344:
.user_label_345:
  mov R0, 5
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 37
  mov [BP-206], R0
  mov R0, 0
  mov [BP-205], R0
  mov R0, __literal_string_35
  mov [BP-204], R0
  lea R0, [BP-206]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_346_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_347_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_347_end:
  mov R0, 24
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_346_continue:
.do_346_end:
  jmp .user_label_165
.user_label_348:
.user_label_349:
  mov R0, 7
  mov [global_gCTROW_i_s0], R0
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-212]
  mov [SP], R0
  mov R0, global_gPLAYER1_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, 5
  mov [BP-209], R0
  mov R0, 0
  mov [BP-208], R0
  mov R0, __literal_string_36
  mov [BP-207], R0
  lea R0, [BP-209]
  mov R1, [R0+0]
  mov [SP+4], R1
  mov R1, [R0+1]
  mov [SP+5], R1
  mov R1, [R0+2]
  mov [SP+6], R1
  call __function_bas_cat
  lea R0, [BP-212]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  lea R0, [BP-215]
  mov [SP], R0
  mov R0, global_gPLAYER2_S_s0
  mov R1, [R0+0]
  mov [SP+4], R1
  mov R1, [R0+1]
  mov [SP+5], R1
  mov R1, [R0+2]
  mov [SP+6], R1
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_cat
  lea R0, [BP-215]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.do_350_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_351_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_351_end:
  mov R0, 25
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_350_continue:
.do_350_end:
  jmp .user_label_165
.user_label_352:
.user_label_353:
  mov R0, [global_gGRX_i_s0]
  isub R0, 13
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORD_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_354:
  mov R0, [global_gGRX_i_s0]
  iadd R0, 47
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORD_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_355:
  mov R0, 0x3F800000
  mov [global_gRST_s_s0], R0
.do_356_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_357_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_357_end:
  mov R0, 26
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_356_continue:
.do_356_end:
  jmp .user_label_173
.user_label_358:
.user_label_359:
  mov R0, [global_gGRX_i_s0]
  isub R0, 13
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_360:
  mov R0, [global_gGRX_i_s0]
  iadd R0, 47
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_361:
  mov R0, 40
  mov [BP-218], R0
  mov R0, 0
  mov [BP-217], R0
  mov R0, __literal_string_37
  mov [BP-216], R0
  lea R0, [BP-218]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_362:
  mov R0, 0x3E99999A
  mov [global_gRST_s_s0], R0
.do_363_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_364_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_364_end:
  mov R0, 27
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_363_continue:
.do_363_end:
  jmp .user_label_173
.user_label_365:
.user_label_366:
  mov R0, [global_gGRX_i_s0]
  isub R0, 13
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_367:
  mov R0, [global_gGRX_i_s0]
  iadd R0, 47
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_368:
  mov R0, 51
  mov [BP-221], R0
  mov R0, 0
  mov [BP-220], R0
  mov R0, __literal_string_38
  mov [BP-219], R0
  lea R0, [BP-221]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_369:
  mov R0, 0x3E99999A
  mov [global_gRST_s_s0], R0
.do_370_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_371_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_371_end:
  mov R0, 28
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_370_continue:
.do_370_end:
  jmp .user_label_173
.user_label_372:
.user_label_373:
  mov R0, [global_gGRX_i_s0]
  isub R0, 13
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_374:
  mov R0, [global_gGRX_i_s0]
  iadd R0, 47
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_375:
  mov R0, 44
  mov [BP-224], R0
  mov R0, 0
  mov [BP-223], R0
  mov R0, __literal_string_39
  mov [BP-222], R0
  lea R0, [BP-224]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_376:
  mov R0, 0x3E99999A
  mov [global_gRST_s_s0], R0
.do_377_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_378_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_378_end:
  mov R0, 29
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_377_continue:
.do_377_end:
  jmp .user_label_173
.user_label_379:
.user_label_380:
  mov R0, [global_gGRX_i_s0]
  isub R0, 13
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_381:
  mov R0, [global_gGRX_i_s0]
  iadd R0, 47
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_382:
  mov R0, 41
  mov [BP-227], R0
  mov R0, 0
  mov [BP-226], R0
  mov R0, __literal_string_40
  mov [BP-225], R0
  lea R0, [BP-227]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_383:
  mov R0, 0x3E99999A
  mov [global_gRST_s_s0], R0
.do_384_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_385_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_385_end:
  mov R0, 30
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_384_continue:
.do_384_end:
  jmp .user_label_173
.user_label_386:
.user_label_387:
  mov R0, 1
  mov [global_gGRI_i_s0], R0
  mov R0, 4
  mov [BP-70], R0
.for_388_start:
  mov R0, [global_gGRI_i_s0]
  mov R1, [BP-70]
  ile R0, R1
  jf R0, .for_388_end
.user_label_389:
  mov R0, [global_gGRX_i_s0]
  isub R0, 13
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_390:
  mov R0, [global_gGRX_i_s0]
  iadd R0, 47
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_391:
  mov R0, 16
  mov [BP-230], R0
  mov R0, 0
  mov [BP-229], R0
  mov R0, __literal_string_41
  mov [BP-228], R0
  lea R0, [BP-230]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_392:
  mov R0, 0x3DCCCCCD
  mov [global_gRST_s_s0], R0
.do_393_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_394_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_394_end:
  mov R0, 31
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_393_continue:
.do_393_end:
  jmp .user_label_173
.user_label_395:
.user_label_396:
  mov R0, [global_gGRX_i_s0]
  isub R0, 13
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_397:
  mov R0, [global_gGRX_i_s0]
  iadd R0, 47
  mov [SP], R0
  mov R0, [global_gGRY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_398:
  mov R0, 16
  mov [BP-233], R0
  mov R0, 0
  mov [BP-232], R0
  mov R0, __literal_string_41
  mov [BP-231], R0
  lea R0, [BP-233]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_399:
  mov R0, 0x3DCCCCCD
  mov [global_gRST_s_s0], R0
.do_400_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_401_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_401_end:
  mov R0, 32
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_400_continue:
.do_400_end:
  jmp .user_label_173
.user_label_402:
.user_label_403:
.for_388_continue:
  mov R0, [global_gGRI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gGRI_i_s0], R1
  jmp .for_388_start
.for_388_end:
.user_label_404:
.user_label_405:
.if_340_end:
.user_label_406:
  jmp .user_label_1046
.user_label_407:
.user_label_408:
.user_label_409:
  mov R0, 2
  mov [global_gEXPLOSIONCOLOR_i_s0], R0
.user_label_410:
  mov R0, 1
  mov [global_gBACKCOLOR_i_s0], R0
.user_label_411:
  mov R0, 1
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  call __function_bas_palette
.user_label_412:
  mov R0, 1
  mov [SP], R0
  mov R0, 1
  mov [SP+1], R0
  mov R0, 46
  mov [SP+2], R0
  call __function_bas_palette
.user_label_413:
  mov R0, 1
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  mov R0, 44
  mov [SP+2], R0
  call __function_bas_palette
.user_label_414:
  mov R0, 1
  mov [SP], R0
  mov R0, 3
  mov [SP+1], R0
  mov R0, 54
  mov [SP+2], R0
  call __function_bas_palette
.user_label_415:
  mov R0, 1
  mov [SP], R0
  mov R0, 5
  mov [SP+1], R0
  mov R0, 7
  mov [SP+2], R0
  call __function_bas_palette
.user_label_416:
  mov R0, 1
  mov [SP], R0
  mov R0, 6
  mov [SP+1], R0
  mov R0, 4
  mov [SP+2], R0
  call __function_bas_palette
.user_label_417:
  mov R0, 1
  mov [SP], R0
  mov R0, 7
  mov [SP+1], R0
  mov R0, 3
  mov [SP+2], R0
  call __function_bas_palette
.user_label_418:
  mov R0, 1
  mov [SP], R0
  mov R0, 9
  mov [SP+1], R0
  mov R0, 63
  mov [SP+2], R0
  call __function_bas_palette
.user_label_419:
  jmp .user_label_1046
.user_label_420:
.user_label_421:
.user_label_422:
.user_label_423:
.user_label_424:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gDGX_i_s0]
  isub R0, 4
  mov [SP+1], R0
  mov R0, [global_gDGY_i_s0]
  mov [SP+2], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 3
  mov [SP+3], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 6
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_425:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gDGX_i_s0]
  isub R0, 5
  mov [SP+1], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 2
  mov [SP+2], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 4
  mov [SP+3], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 4
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_426:
.user_label_427:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gDGX_i_s0]
  isub R0, 3
  mov [SP+1], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 2
  mov [SP+2], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 2
  mov [SP+3], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 2
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 0
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_428:
.user_label_429:
  mov R0, -2
  mov [global_gDGI_i_s0], R0
  mov R0, -1
  mov [BP-71], R0
.for_430_start:
  mov R0, [global_gDGI_i_s0]
  mov R1, [BP-71]
  ile R0, R1
  jf R0, .for_430_end
.user_label_431:
  mov R0, [global_gDGX_i_s0]
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 4
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  call __function_bas_pset
.user_label_432:
  mov R0, [global_gDGX_i_s0]
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  iadd R0, 3
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 4
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  call __function_bas_pset
.user_label_433:
.for_430_continue:
  mov R0, [global_gDGI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gDGI_i_s0], R1
  jmp .for_430_start
.for_430_end:
.user_label_434:
.user_label_435:
.user_label_436:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gDGX_i_s0]
  isub R0, 3
  mov [SP+1], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 7
  mov [SP+2], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 2
  mov [SP+3], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 7
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_437:
.user_label_438:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gDGX_i_s0]
  isub R0, 8
  mov [SP+1], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 8
  mov [SP+2], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 7
  mov [SP+3], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 14
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_439:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gDGX_i_s0]
  isub R0, 6
  mov [SP+1], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 15
  mov [SP+2], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 5
  mov [SP+3], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 20
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_440:
.user_label_441:
  mov R0, 0
  mov [global_gDGI_i_s0], R0
  mov R0, 4
  mov [BP-72], R0
.for_442_start:
  mov R0, [global_gDGI_i_s0]
  mov R1, [BP-72]
  ile R0, R1
  jf R0, .for_442_end
.user_label_443:
  mov R0, 0x40400000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, 0x41100000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x41000000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gDGX_i_s0]
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 25
  mov [SP+1], R0
  mov R0, 10
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_444:
  mov R0, 0x41700000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x41000000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, [global_gPI_s_s0]
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gDGX_i_s0]
  isub R0, 6
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 25
  mov [SP+1], R0
  mov R0, 10
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_445:
.for_442_continue:
  mov R0, [global_gDGI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gDGI_i_s0], R1
  jmp .for_442_start
.for_442_end:
.user_label_446:
.user_label_447:
.user_label_448:
  mov R0, 0x40400000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40000000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, [global_gDGX_i_s0]
  isub R0, 5
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 10
  mov [SP+1], R0
  mov R0, 5
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0x00000000
  mov [SP+8], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  call __function_bas_arc
.user_label_449:
  mov R0, 0x40400000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40000000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 5
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 10
  mov [SP+1], R0
  mov R0, 5
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gPI_s_s0]
  mov [SP+6], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_450:
.user_label_451:
  mov R0, -5
  mov [global_gDGI_i_s0], R0
  mov R0, -1
  mov [BP-73], R0
.for_452_start:
  mov R0, [global_gDGI_i_s0]
  mov R1, [BP-73]
  ile R0, R1
  jf R0, .for_452_end
.user_label_453:
  mov R0, [global_gDGARMS_i_s0]
  mov [BP-74], R0
  mov R0, [BP-74]
  mov R1, [global_gRIGHTUP_i_s0]
  ieq R0, R1
  jf R0, .if_454_else
.user_label_455:
  mov R0, 0x40400000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, 0x40A00000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gDGX_i_s0]
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 14
  mov [SP+1], R0
  mov R0, 9
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_456:
  mov R0, 0x40E00000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, [global_gPI_s_s0]
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 5
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 4
  mov [SP+1], R0
  mov R0, 9
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_457:
  jmp .if_454_end
.if_454_else:
  mov R0, [BP-74]
  mov R1, [global_gLEFTUP_i_s0]
  ieq R0, R1
  jf R0, .if_458_else
.user_label_459:
  mov R0, 0x40400000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, 0x40A00000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gDGX_i_s0]
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 4
  mov [SP+1], R0
  mov R0, 9
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_460:
  mov R0, 0x40E00000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, [global_gPI_s_s0]
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 5
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 14
  mov [SP+1], R0
  mov R0, 9
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_461:
  jmp .if_458_end
.if_458_else:
  mov R0, [BP-74]
  mov R1, [global_gARMSDOWN_i_s0]
  ieq R0, R1
  jf R0, .if_462_end
.user_label_463:
  mov R0, 0x40400000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, 0x40A00000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gDGX_i_s0]
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 14
  mov [SP+1], R0
  mov R0, 9
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_464:
  mov R0, 0x40E00000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, [global_gPI_s_s0]
  mov [SP], R0
  mov R0, 0x40800000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 5
  mov R1, [global_gDGI_i_s0]
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 14
  mov [SP+1], R0
  mov R0, 9
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_465:
.if_462_end:
.if_458_end:
.if_454_end:
.user_label_466:
.for_452_continue:
  mov R0, [global_gDGI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gDGI_i_s0], R1
  jmp .for_452_start
.for_452_end:
.user_label_467:
.user_label_468:
.user_label_469:
  mov R0, [global_gDGARMS_i_s0]
  mov [BP-75], R0
  mov R0, [BP-75]
  mov R1, [global_gRIGHTUP_i_s0]
  ieq R0, R1
  jf R0, .if_470_else
.user_label_471:
  mov R0, [global_gDGX_i_s0]
  isub R0, 15
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  isub R0, 1
  mov [SP+1], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 14
  mov [SP+2], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 28
  mov [SP+3], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+4], R0
  call __function_bas_get
.user_label_472:
  jmp .if_470_end
.if_470_else:
  mov R0, [BP-75]
  mov R1, [global_gLEFTUP_i_s0]
  ieq R0, R1
  jf R0, .if_473_else
.user_label_474:
  mov R0, [global_gDGX_i_s0]
  isub R0, 15
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  isub R0, 1
  mov [SP+1], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 14
  mov [SP+2], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 28
  mov [SP+3], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+4], R0
  call __function_bas_get
.user_label_475:
  jmp .if_473_end
.if_473_else:
  mov R0, [BP-75]
  mov R1, [global_gARMSDOWN_i_s0]
  ieq R0, R1
  jf R0, .if_476_end
.user_label_477:
  mov R0, [global_gDGX_i_s0]
  isub R0, 15
  mov [SP], R0
  mov R0, [global_gDGY_i_s0]
  isub R0, 1
  mov [SP+1], R0
  mov R0, [global_gDGX_i_s0]
  iadd R0, 14
  mov [SP+2], R0
  mov R0, [global_gDGY_i_s0]
  iadd R0, 28
  mov [SP+3], R0
  mov R0, global_gGORD_iA_s0
  mov [SP+4], R0
  call __function_bas_get
.user_label_478:
.if_476_end:
.if_473_end:
.if_470_end:
.user_label_479:
  jmp .user_label_1046
.user_label_480:
.user_label_481:
.user_label_482:
.user_label_483:
  mov R0, [global_gSCRWIDTH_i_s0]
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  call __function_bas_idiv
  mov [global_gSNX_i_s0], R0
.user_label_484:
  mov R0, 25
  mov [global_gSNY_i_s0], R0
.user_label_485:
.user_label_486:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  isub R0, 22
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 18
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  iadd R0, 22
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 18
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gBACKATTR_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_487:
.user_label_488:
  mov R0, [global_gSNX_i_s0]
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  mov [SP+1], R0
  mov R0, 12
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+4], R0
  call __function_bas_circle
.user_label_489:
  mov R0, [global_gSNX_i_s0]
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 0
  mov [SP+5], R0
  call __function_bas_paint
.user_label_490:
.user_label_491:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  isub R0, 20
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  iadd R0, 20
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_492:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 15
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 15
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_493:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  isub R0, 15
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 10
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  iadd R0, 15
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 10
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_494:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  isub R0, 15
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 10
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  iadd R0, 15
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 10
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_495:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  isub R0, 8
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 13
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  iadd R0, 8
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 13
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_496:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  isub R0, 8
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 13
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  iadd R0, 8
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 13
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_497:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  isub R0, 18
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 5
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  iadd R0, 18
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 5
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_498:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSNX_i_s0]
  isub R0, 18
  mov [SP+1], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 5
  mov [SP+2], R0
  mov R0, [global_gSNX_i_s0]
  iadd R0, 18
  mov [SP+3], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 5
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gSUNATTR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  call __function_bas_line
.user_label_499:
.user_label_500:
  mov R0, [global_gSNMOUTH_i_s0]
  jf R0, .if_501_else
.user_label_502:
  mov R0, [global_gSNX_i_s0]
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 5
  mov [SP+1], R0
  mov R0, 3
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  call __function_bas_circle
.user_label_503:
  mov R0, [global_gSNX_i_s0]
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  iadd R0, 5
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, 1
  mov [SP+4], R0
  mov R0, 0
  mov [SP+5], R0
  call __function_bas_paint
.user_label_504:
  jmp .if_501_end
.if_501_else:
.user_label_505:
  mov R0, 0x43520000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x43340000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, 0x43A50000
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [SP], R0
  mov R0, 0x43340000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-253], R0
  mov R0, [global_gSNX_i_s0]
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  mov [SP+1], R0
  mov R0, 8
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, 1
  mov [SP+7], R0
  mov R0, 0
  mov [SP+9], R0
  mov R0, 0x00000000
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP+6], R0
  mov R0, [BP-253]
  mov [SP+8], R0
  call __function_bas_arc
.user_label_506:
.if_501_end:
.user_label_507:
.user_label_508:
  mov R0, [global_gSNX_i_s0]
  isub R0, 3
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 2
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  call __function_bas_circle
.user_label_509:
  mov R0, [global_gSNX_i_s0]
  iadd R0, 3
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 2
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  call __function_bas_circle
.user_label_510:
  mov R0, [global_gSNX_i_s0]
  isub R0, 3
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 2
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  call __function_bas_pset
.user_label_511:
  mov R0, [global_gSNX_i_s0]
  iadd R0, 3
  mov [SP], R0
  mov R0, [global_gSNY_i_s0]
  isub R0, 2
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, 0
  mov [SP+4], R0
  call __function_bas_pset
.user_label_512:
  jmp .user_label_1046
.user_label_513:
.user_label_514:
.user_label_515:
.user_label_516:
  mov R0, [global_gDBROT_i_s0]
  mov [BP-76], R0
  mov R0, [BP-76]
  mov R1, R0
  ieq R1, 0
  jt R1, .case_518
  mov R1, R0
  ieq R1, 1
  jt R1, .case_522
  mov R1, R0
  ieq R1, 2
  jt R1, .case_526
  mov R1, R0
  ieq R1, 3
  jt R1, .case_530
  jmp .switch_517_end
.case_518:
.user_label_519:
  mov R0, [global_gDBDRAW_i_s0]
  jf R0, .if_520_else
  mov R0, [global_gDBX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDBY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, global_gBANL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
  jmp .if_520_end
.if_520_else:
  mov R0, [global_gDBX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDBY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, global_gBANL_iA_s0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
.if_520_end:
.user_label_521:
  jmp .switch_517_end
.case_522:
.user_label_523:
  mov R0, [global_gDBDRAW_i_s0]
  jf R0, .if_524_else
  mov R0, [global_gDBX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDBY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, global_gBANU_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
  jmp .if_524_end
.if_524_else:
  mov R0, [global_gDBX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDBY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, global_gBANU_iA_s0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
.if_524_end:
.user_label_525:
  jmp .switch_517_end
.case_526:
.user_label_527:
  mov R0, [global_gDBDRAW_i_s0]
  jf R0, .if_528_else
  mov R0, [global_gDBX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDBY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, global_gBAND_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
  jmp .if_528_end
.if_528_else:
  mov R0, [global_gDBX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDBY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, global_gBAND_iA_s0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
.if_528_end:
.user_label_529:
  jmp .switch_517_end
.case_530:
.user_label_531:
  mov R0, [global_gDBDRAW_i_s0]
  jf R0, .if_532_else
  mov R0, [global_gDBX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDBY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, global_gBANR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
  jmp .if_532_end
.if_532_else:
  mov R0, [global_gDBX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDBY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, global_gBANR_iA_s0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
.if_532_end:
.user_label_533:
  jmp .switch_517_end
.switch_517_end:
.user_label_534:
  jmp .user_label_1046
.user_label_535:
.user_label_536:
.user_label_537:
  mov R0, 2
  mov [global_gMCX_i_s0], R0
.user_label_538:
.user_label_539:
  mov R0, 0x3F800000
  mov [SP], R0
  call __function_bas_rnd
  mov R1, 0x40C00000
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_floorf
  mov R1, 0x3F800000
  fadd R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gMCSLOPE_i_s0], R0
.user_label_540:
  mov R0, [global_gMCSLOPE_i_s0]
  mov [BP-77], R0
  mov R0, [BP-77]
  isub R0, 1
  mov R1, R0
  ilt R1, 0
  jt R1, .switch_541_end
  mov R1, R0
  igt R1, 5
  jt R1, .switch_541_end
  mov R1, .jtab_92
  iadd R1, R0
  mov R1, [R1]
  jmp R1
.jtab_92:
  pointer .case_542
  pointer .case_545
  pointer .case_548
  pointer .case_549
  pointer .case_550
  pointer .case_553
.case_542:
.user_label_543:
  mov R0, 15
  mov [global_gMCNEWHT_i_s0], R0
.user_label_544:
  jmp .switch_541_end
.case_545:
.user_label_546:
  mov R0, 130
  mov [global_gMCNEWHT_i_s0], R0
.user_label_547:
  jmp .switch_541_end
.case_548:
.case_549:
.case_550:
.user_label_551:
  mov R0, 15
  mov [global_gMCNEWHT_i_s0], R0
.user_label_552:
  jmp .switch_541_end
.case_553:
.user_label_554:
  mov R0, 130
  mov [global_gMCNEWHT_i_s0], R0
.user_label_555:
  jmp .switch_541_end
.switch_541_end:
.user_label_556:
  mov R0, [global_gSCRHEIGHT_i_s0]
  isub R0, 15
  mov [global_gMCBOTTOM_i_s0], R0
.user_label_557:
  mov R0, 10
  mov [global_gMCHTINC_i_s0], R0
.user_label_558:
  mov R0, 37
  mov [global_gMCDEFW_i_s0], R0
.user_label_559:
  mov R0, 120
  mov [global_gMCRANDH_i_s0], R0
.user_label_560:
  mov R0, 3
  mov [global_gMCWINW_i_s0], R0
.user_label_561:
  mov R0, 6
  mov [global_gMCWINH_i_s0], R0
.user_label_562:
  mov R0, 15
  mov [global_gMCWDIFV_i_s0], R0
.user_label_563:
  mov R0, 10
  mov [global_gMCWDIFH_i_s0], R0
.user_label_564:
  mov R0, 1
  mov [global_gMCCUR_i_s0], R0
.user_label_565:
.for_566_start:
.user_label_567:
  mov R0, [global_gMCSLOPE_i_s0]
  mov [BP-78], R0
  mov R0, [BP-78]
  ieq R0, 1
  jf R0, .if_568_else
.user_label_569:
  mov R0, [global_gMCNEWHT_i_s0]
  mov R1, [global_gMCHTINC_i_s0]
  iadd R0, R1
  mov [global_gMCNEWHT_i_s0], R0
.user_label_570:
  jmp .if_568_end
.if_568_else:
  mov R0, [BP-78]
  ieq R0, 2
  jf R0, .if_571_else
.user_label_572:
  mov R0, [global_gMCNEWHT_i_s0]
  mov R1, [global_gMCHTINC_i_s0]
  isub R0, R1
  mov [global_gMCNEWHT_i_s0], R0
.user_label_573:
  jmp .if_571_end
.if_571_else:
  mov R0, [BP-78]
  ige R0, 3
  jf R0, .if_574_end
  mov R0, [BP-78]
  ile R0, 5
  jf R0, .if_574_end
.user_label_575:
  mov R0, [global_gMCX_i_s0]
  mov [BP-252], R0
  mov R1, [global_gSCRWIDTH_i_s0]
  mov [SP], R1
  mov R1, 2
  mov [SP+1], R1
  call __function_bas_idiv
  mov R1, R0
  mov R0, [BP-252]
  igt R0, R1
  jf R0, .if_576_else
.user_label_577:
  mov R0, [global_gMCNEWHT_i_s0]
  mov R1, 2
  mov R2, [global_gMCHTINC_i_s0]
  imul R1, R2
  isub R0, R1
  mov [global_gMCNEWHT_i_s0], R0
.user_label_578:
  jmp .if_576_end
.if_576_else:
.user_label_579:
  mov R0, [global_gMCNEWHT_i_s0]
  mov R1, 2
  mov R2, [global_gMCHTINC_i_s0]
  imul R1, R2
  iadd R0, R1
  mov [global_gMCNEWHT_i_s0], R0
.user_label_580:
.if_576_end:
.user_label_581:
.if_574_end:
.if_571_end:
.if_568_end:
.user_label_582:
.user_label_583:
  mov R0, 0x3F800000
  mov [SP], R0
  call __function_bas_rnd
  mov R1, [global_gMCDEFW_i_s0]
  cif R1
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_floorf
  mov R1, 0x3F800000
  fadd R0, R1
  mov R1, [global_gMCDEFW_i_s0]
  cif R1
  fadd R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gMCBW_i_s0], R0
.user_label_584:
  mov R0, [global_gMCX_i_s0]
  mov R1, [global_gMCBW_i_s0]
  iadd R0, R1
  mov R1, [global_gSCRWIDTH_i_s0]
  igt R0, R1
  jf R0, .if_585_end
  mov R0, [global_gSCRWIDTH_i_s0]
  mov R1, [global_gMCX_i_s0]
  isub R0, R1
  isub R0, 2
  mov [global_gMCBW_i_s0], R0
.if_585_end:
.user_label_586:
.user_label_587:
  mov R0, 0x3F800000
  mov [SP], R0
  call __function_bas_rnd
  mov R1, [global_gMCRANDH_i_s0]
  cif R1
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_floorf
  mov R1, 0x3F800000
  fadd R0, R1
  mov R1, [global_gMCNEWHT_i_s0]
  cif R1
  fadd R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gMCBH_i_s0], R0
.user_label_588:
  mov R0, [global_gMCBH_i_s0]
  mov R1, [global_gMCHTINC_i_s0]
  ilt R0, R1
  jf R0, .if_589_end
  mov R0, [global_gMCHTINC_i_s0]
  mov [global_gMCBH_i_s0], R0
.if_589_end:
.user_label_590:
  mov R0, [global_gMCBOTTOM_i_s0]
  mov R1, [global_gMCBH_i_s0]
  isub R0, R1
  mov R1, [global_gMAXHEIGHT_i_s0]
  mov R2, [global_gGHEIGHT_i_s0]
  iadd R1, R2
  ile R0, R1
  jf R0, .if_591_end
  mov R0, [global_gMAXHEIGHT_i_s0]
  mov R1, [global_gGHEIGHT_i_s0]
  iadd R0, R1
  isub R0, 5
  mov [global_gMCBH_i_s0], R0
.if_591_end:
.user_label_592:
  mov R0, [global_gMCX_i_s0]
  mov R1, [global_gBCOORX_iA_s0]
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, global_gBCOORX_iA_s0
  mov [SP], R2
  mov R2, [global_gMCCUR_i_s0]
  mov [SP+1], R2
  call __function_bas_ix1
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  iadd R1, R2
  mov [R1], R0
.user_label_593:
  mov R0, [global_gMCBOTTOM_i_s0]
  mov R1, [global_gMCBH_i_s0]
  isub R0, R1
  mov R1, [global_gBCOORY_iA_s0]
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, global_gBCOORY_iA_s0
  mov [SP], R2
  mov R2, [global_gMCCUR_i_s0]
  mov [SP+1], R2
  call __function_bas_ix1
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  iadd R1, R2
  mov [R1], R0
.user_label_594:
  mov R0, 0x3F800000
  mov [SP], R0
  call __function_bas_rnd
  mov R1, 0x40400000
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_floorf
  mov R1, 0x40800000
  fadd R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gMCCOLOR_i_s0], R0
.user_label_595:
.user_label_596:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gMCX_i_s0]
  isub R0, 1
  mov [SP+1], R0
  mov R0, [global_gMCBOTTOM_i_s0]
  iadd R0, 1
  mov [SP+2], R0
  mov R0, [global_gMCX_i_s0]
  mov R1, [global_gMCBW_i_s0]
  iadd R0, R1
  iadd R0, 1
  mov [SP+3], R0
  mov R0, [global_gMCBOTTOM_i_s0]
  mov R1, [global_gMCBH_i_s0]
  isub R0, R1
  isub R0, 1
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gBACKATTR_i_s0]
  mov [SP+6], R0
  mov R0, 1
  mov [SP+7], R0
  call __function_bas_line
.user_label_597:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gMCX_i_s0]
  mov [SP+1], R0
  mov R0, [global_gMCBOTTOM_i_s0]
  mov [SP+2], R0
  mov R0, [global_gMCX_i_s0]
  mov R1, [global_gMCBW_i_s0]
  iadd R0, R1
  mov [SP+3], R0
  mov R0, [global_gMCBOTTOM_i_s0]
  mov R1, [global_gMCBH_i_s0]
  isub R0, R1
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gMCCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_598:
.user_label_599:
  mov R0, [global_gMCX_i_s0]
  iadd R0, 3
  mov [global_gMCC_i_s0], R0
.user_label_600:
.for_601_start:
.user_label_602:
  mov R0, [global_gMCBH_i_s0]
  isub R0, 3
  mov [global_gMCI_i_s0], R0
  mov R0, 7
  mov [BP-79], R0
  mov R0, [global_gMCWDIFV_i_s0]
  imul R0, -1
  mov [BP-80], R0
.for_603_start:
  mov R0, [BP-80]
  ige R0, 0
  jf R0, .cond_else_93
  mov R0, [global_gMCI_i_s0]
  mov R1, [BP-79]
  ile R0, R1
  jmp .cond_end_94
.cond_else_93:
  mov R0, [global_gMCI_i_s0]
  mov R1, [BP-79]
  ige R0, R1
.cond_end_94:
  jf R0, .for_603_end
.user_label_604:
  mov R0, 0x3F800000
  mov [SP], R0
  call __function_bas_rnd
  mov R1, 0x40800000
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_floorf
  mov R1, 0x00000000
  feq R0, R1
  jf R0, .if_605_else
  mov R0, 8
  mov [global_gMCWINC_i_s0], R0
  jmp .if_605_end
.if_605_else:
  mov R0, [global_gWINDOWCOLOR_i_s0]
  mov [global_gMCWINC_i_s0], R0
.if_605_end:
.user_label_606:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gMCC_i_s0]
  mov [SP+1], R0
  mov R0, [global_gMCBOTTOM_i_s0]
  mov R1, [global_gMCI_i_s0]
  isub R0, R1
  mov [SP+2], R0
  mov R0, [global_gMCC_i_s0]
  mov R1, [global_gMCWINW_i_s0]
  iadd R0, R1
  mov [SP+3], R0
  mov R0, [global_gMCBOTTOM_i_s0]
  mov R1, [global_gMCI_i_s0]
  isub R0, R1
  mov R1, [global_gMCWINH_i_s0]
  iadd R0, R1
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gMCWINC_i_s0]
  mov [SP+6], R0
  mov R0, 2
  mov [SP+7], R0
  call __function_bas_line
.user_label_607:
.for_603_continue:
  mov R0, [global_gMCI_i_s0]
  mov R1, [BP-80]
  iadd R0, R1
  mov [global_gMCI_i_s0], R0
  jmp .for_603_start
.for_603_end:
.user_label_608:
.user_label_609:
  mov R0, [global_gMCC_i_s0]
  mov R1, [global_gMCWDIFH_i_s0]
  iadd R0, R1
  mov [global_gMCC_i_s0], R0
.user_label_610:
  mov R0, [global_gMCC_i_s0]
  mov R1, [global_gMCX_i_s0]
  mov R2, [global_gMCBW_i_s0]
  iadd R1, R2
  isub R1, 3
  ige R0, R1
  jf R0, .if_611_end
  jmp .for_601_end
.if_611_end:
.for_601_continue:
  jmp .for_601_start
.for_601_end:
.user_label_612:
.user_label_613:
  mov R0, [global_gMCX_i_s0]
  mov R1, [global_gMCBW_i_s0]
  iadd R0, R1
  iadd R0, 2
  mov [global_gMCX_i_s0], R0
.user_label_614:
  mov R0, [global_gMCCUR_i_s0]
  iadd R0, 1
  mov [global_gMCCUR_i_s0], R0
.user_label_615:
  mov R0, [global_gMCX_i_s0]
  mov R1, [global_gSCRWIDTH_i_s0]
  mov R2, [global_gMCHTINC_i_s0]
  isub R1, R2
  igt R0, R1
  jf R0, .if_616_end
  jmp .for_566_end
.if_616_end:
.for_566_continue:
  jmp .for_566_start
.for_566_end:
.user_label_617:
.user_label_618:
  mov R0, [global_gMCCUR_i_s0]
  isub R0, 1
  mov [global_gLASTBUILDING_i_s0], R0
.user_label_619:
.user_label_620:
  mov R0, 0x3F800000
  mov [SP], R0
  call __function_bas_rnd
  mov R1, 0x41200000
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_floorf
  mov R1, 0x3F800000
  fadd R0, R1
  mov R1, 0x40A00000
  fsub R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gWIND_i_s0], R0
.user_label_621:
  mov R0, 0x3F800000
  mov [SP], R0
  call __function_bas_rnd
  mov R1, 0x40400000
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_floorf
  mov R1, 0x00000000
  feq R0, R1
  jf R0, .if_622_end
.user_label_623:
  mov R0, [global_gWIND_i_s0]
  igt R0, 0
  jf R0, .if_624_else
.user_label_625:
  mov R0, [global_gWIND_i_s0]
  cif R0
  mov [BP-252], R0
  mov [BP-253], R0
  mov R1, 0x3F800000
  mov [SP], R1
  call __function_bas_rnd
  mov R1, R0
  mov R0, [BP-253]
  mov R2, 0x41200000
  fmul R1, R2
  mov [BP-253], R1
  mov R1, [BP-253]
  mov [SP], R1
  call __function_floorf
  mov R1, R0
  mov R0, [BP-252]
  fadd R0, R1
  mov R1, 0x3F800000
  fadd R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gWIND_i_s0], R0
.user_label_626:
  jmp .if_624_end
.if_624_else:
.user_label_627:
  mov R0, [global_gWIND_i_s0]
  cif R0
  mov [BP-252], R0
  mov [BP-253], R0
  mov R1, 0x3F800000
  mov [SP], R1
  call __function_bas_rnd
  mov R1, R0
  mov R0, [BP-253]
  mov R2, 0x41200000
  fmul R1, R2
  mov [BP-253], R1
  mov R1, [BP-253]
  mov [SP], R1
  call __function_floorf
  mov R1, R0
  mov R0, [BP-252]
  fsub R0, R1
  mov R1, 0x3F800000
  fsub R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gWIND_i_s0], R0
.user_label_628:
.if_624_end:
.user_label_629:
.if_622_end:
.user_label_630:
.user_label_631:
  mov R0, [global_gWIND_i_s0]
  ine R0, 0
  jf R0, .if_632_end
.user_label_633:
  mov R0, [global_gWIND_i_s0]
  imul R0, 3
  mov [BP-252], R0
  mov R1, [global_gSCRWIDTH_i_s0]
  mov [SP], R1
  mov R1, 320
  mov [SP+1], R1
  call __function_bas_idiv
  mov R1, R0
  mov R0, [BP-252]
  imul R0, R1
  mov [global_gMCLINE_i_s0], R0
.user_label_634:
  mov R0, [global_gSCRWIDTH_i_s0]
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  call __function_bas_idiv
  mov [BP-252], R0
  mov R0, [global_gSCRWIDTH_i_s0]
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  call __function_bas_idiv
  mov R1, [global_gMCLINE_i_s0]
  iadd R0, R1
  mov [BP-253], R0
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSCRHEIGHT_i_s0]
  isub R0, 5
  mov [SP+2], R0
  mov R0, [global_gSCRHEIGHT_i_s0]
  isub R0, 5
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gEXPLOSIONCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  mov R0, [BP-252]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+3], R0
  call __function_bas_line
.user_label_635:
  mov R0, [global_gWIND_i_s0]
  igt R0, 0
  jf R0, .if_636_else
  mov R0, -2
  mov [global_gMCARROW_i_s0], R0
  jmp .if_636_end
.if_636_else:
  mov R0, 2
  mov [global_gMCARROW_i_s0], R0
.if_636_end:
.user_label_637:
  mov R0, [global_gSCRWIDTH_i_s0]
  cif R0
  mov [SP], R0
  mov R0, 0x40000000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov R1, [global_gMCLINE_i_s0]
  cif R1
  fadd R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gSCRWIDTH_i_s0]
  cif R0
  mov [SP], R0
  mov R0, 0x40000000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov R1, [global_gMCLINE_i_s0]
  cif R1
  fadd R0, R1
  mov R1, [global_gMCARROW_i_s0]
  cif R1
  fadd R0, R1
  mov [BP-253], R0
  mov R0, [BP-253]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSCRHEIGHT_i_s0]
  isub R0, 5
  mov [SP+2], R0
  mov R0, [global_gSCRHEIGHT_i_s0]
  isub R0, 7
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gEXPLOSIONCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  mov R0, [BP-252]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+3], R0
  call __function_bas_line
.user_label_638:
  mov R0, [global_gSCRWIDTH_i_s0]
  cif R0
  mov [SP], R0
  mov R0, 0x40000000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov R1, [global_gMCLINE_i_s0]
  cif R1
  fadd R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gSCRWIDTH_i_s0]
  cif R0
  mov [SP], R0
  mov R0, 0x40000000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov R1, [global_gMCLINE_i_s0]
  cif R1
  fadd R0, R1
  mov R1, [global_gMCARROW_i_s0]
  cif R1
  fadd R0, R1
  mov [BP-253], R0
  mov R0, [BP-253]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gSCRHEIGHT_i_s0]
  isub R0, 5
  mov [SP+2], R0
  mov R0, [global_gSCRHEIGHT_i_s0]
  isub R0, 3
  mov [SP+4], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gEXPLOSIONCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  mov R0, [BP-252]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+3], R0
  call __function_bas_line
.user_label_639:
.if_632_end:
.user_label_640:
  jmp .user_label_1046
.user_label_641:
.user_label_642:
.user_label_643:
  mov R0, 14
  mov [global_gPLXADJ_i_s0], R0
.user_label_644:
  mov R0, 30
  mov [global_gPLYADJ_i_s0], R0
.user_label_645:
  mov R0, 1
  mov [global_gPLI_i_s0], R0
  mov R0, 2
  mov [BP-81], R0
.for_646_start:
  mov R0, [global_gPLI_i_s0]
  mov R1, [BP-81]
  ile R0, R1
  jf R0, .for_646_end
.user_label_647:
  mov R0, [global_gPLI_i_s0]
  ieq R0, 1
  jf R0, .if_648_else
  mov R0, 0x3F800000
  mov [SP], R0
  call __function_bas_rnd
  mov R1, 0x40000000
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_floorf
  mov R1, 0x40000000
  fadd R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gPLB_i_s0], R0
  jmp .if_648_end
.if_648_else:
  mov R0, [global_gLASTBUILDING_i_s0]
  cif R0
  mov [BP-252], R0
  mov [BP-253], R0
  mov R1, 0x3F800000
  mov [SP], R1
  call __function_bas_rnd
  mov R1, R0
  mov R0, [BP-253]
  mov R2, 0x40000000
  fmul R1, R2
  mov [BP-253], R1
  mov R1, [BP-253]
  mov [SP], R1
  call __function_floorf
  mov R1, R0
  mov R0, [BP-252]
  fsub R0, R1
  mov R1, 0x3F800000
  fsub R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gPLB_i_s0], R0
.if_648_end:
.user_label_649:
  mov R0, [global_gBCOORX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gBCOORX_iA_s0
  mov [SP], R1
  mov R1, [global_gPLB_i_s0]
  iadd R1, 1
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov R1, [global_gBCOORX_iA_s0]
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, global_gBCOORX_iA_s0
  mov [SP], R2
  mov R2, [global_gPLB_i_s0]
  mov [SP+1], R2
  call __function_bas_ix1
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  iadd R1, R2
  mov R1, [R1]
  isub R0, R1
  mov [global_gPLW_i_s0], R0
.user_label_650:
  mov R0, [global_gBCOORX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gBCOORX_iA_s0
  mov [SP], R1
  mov R1, [global_gPLB_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  cif R0
  mov [BP-252], R0
  mov R1, [global_gPLW_i_s0]
  cif R1
  mov [SP], R1
  mov R1, 0x40000000
  mov [SP+1], R1
  call __function_bas_fdiv
  mov R1, R0
  mov R0, [BP-252]
  fadd R0, R1
  mov R1, [global_gPLXADJ_i_s0]
  cif R1
  fsub R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov R1, [global_gGORILLAX_iA_s0]
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, global_gGORILLAX_iA_s0
  mov [SP], R2
  mov R2, [global_gPLI_i_s0]
  mov [SP+1], R2
  call __function_bas_ix1
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  iadd R1, R2
  mov [R1], R0
.user_label_651:
  mov R0, [global_gBCOORY_iA_s0]
  mov [BP-252], R0
  mov R1, global_gBCOORY_iA_s0
  mov [SP], R1
  mov R1, [global_gPLB_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov R1, [global_gPLYADJ_i_s0]
  isub R0, R1
  mov R1, [global_gGORILLAY_iA_s0]
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, global_gGORILLAY_iA_s0
  mov [SP], R2
  mov R2, [global_gPLI_i_s0]
  mov [SP+1], R2
  call __function_bas_ix1
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  iadd R1, R2
  mov [R1], R0
.user_label_652:
  mov R0, [global_gGORILLAX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAX_iA_s0
  mov [SP], R1
  mov R1, [global_gPLI_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-252], R0
  mov R0, [global_gGORILLAY_iA_s0]
  mov [BP-253], R0
  mov R1, global_gGORILLAY_iA_s0
  mov [SP], R1
  mov R1, [global_gPLI_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-253]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-253], R0
  mov R0, global_gGORD_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
.user_label_653:
.for_646_continue:
  mov R0, [global_gPLI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gPLI_i_s0], R1
  jmp .for_646_start
.for_646_end:
.user_label_654:
.user_label_655:
  jmp .user_label_1046
.user_label_656:
.user_label_657:
.user_label_658:
  mov R0, 0
  mov R1, [global_gTOTALWINS_iA_s0]
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, global_gTOTALWINS_iA_s0
  mov [SP], R2
  mov R2, 1
  mov [SP+1], R2
  call __function_bas_ix1
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  iadd R1, R2
  mov [R1], R0
.user_label_659:
  mov R0, 0
  mov R1, [global_gTOTALWINS_iA_s0]
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, global_gTOTALWINS_iA_s0
  mov [SP], R2
  mov R2, 2
  mov [SP+1], R2
  call __function_bas_ix1
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  iadd R1, R2
  mov [R1], R0
.user_label_660:
  mov R0, 1
  mov [global_gPYJ_i_s0], R0
.user_label_661:
  mov R0, 1
  mov [global_gPYROUND_i_s0], R0
  mov R0, [global_gNUMGAMES_i_s0]
  mov [BP-82], R0
.for_662_start:
  mov R0, [global_gPYROUND_i_s0]
  mov R1, [BP-82]
  ile R0, R1
  jf R0, .for_662_end
.user_label_663:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_664:
  call __function_bas_timer
  mov R1, 0x42700000
  fmul R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_randomize
.user_label_665:
.do_666_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_667_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_667_end:
  mov R0, 33
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_666_continue:
.do_666_end:
  jmp .user_label_536
.user_label_668:
.user_label_669:
.do_670_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_671_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_671_end:
  mov R0, 34
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_670_continue:
.do_670_end:
  jmp .user_label_642
.user_label_672:
.user_label_673:
  mov R0, [global_gSUNHAPPY_i_s0]
  mov [global_gSNMOUTH_i_s0], R0
.do_674_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_675_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_675_end:
  mov R0, 35
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_674_continue:
.do_674_end:
  jmp .user_label_481
.user_label_676:
.user_label_677:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gPYHIT_i_s0], R0
.user_label_678:
.for_679_start:
  mov R0, [global_gPYHIT_i_s0]
  mov R1, [global_gFALSE_i_s0]
  ieq R0, R1
  jf R0, .for_679_end
.user_label_680:
  mov R0, 1
  mov R1, [global_gPYJ_i_s0]
  isub R0, R1
  mov [global_gPYJ_i_s0], R0
.user_label_681:
  mov R0, 1
  mov [SP], R0
  mov R0, 1
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_locate
.user_label_682:
  mov R0, global_gPLAYER1_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pnl
.user_label_683:
  mov R0, [global_gMAXCOL_i_s0]
  isub R0, 1
  mov [BP-252], R0
  mov R1, global_gPLAYER2_S_s0
  mov R2, [R1+0]
  mov [SP+0], R2
  mov R2, [R1+1]
  mov [SP+1], R2
  mov R2, [R1+2]
  mov [SP+2], R2
  call __function_bas_len
  mov R1, R0
  mov R0, [BP-252]
  isub R0, R1
  mov [BP-252], R0
  mov R0, 1
  mov [SP], R0
  mov R0, 1
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_locate
.user_label_684:
  mov R0, global_gPLAYER2_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pnl
.user_label_685:
  mov R0, 23
  mov [global_gCTROW_i_s0], R0
.user_label_686:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  mov R0, [global_gTOTALWINS_iA_s0]
  mov [BP-252], R0
  mov R1, global_gTOTALWINS_iA_s0
  mov [SP], R1
  mov R1, 1
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-252], R0
  lea R0, [BP-203]
  mov [SP], R0
  mov R0, [BP-252]
  mov [SP+1], R0
  call __function_bas_istr
  lea R0, [BP-203]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  lea R0, [BP-206]
  mov [SP], R0
  mov R0, 2
  mov [SP+4], R0
  mov R0, -1
  mov [SP+5], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_mid
  lea R0, [BP-206]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  lea R0, [BP-212]
  mov [SP], R0
  mov R0, 7
  mov [BP-209], R0
  mov R0, 0
  mov [BP-208], R0
  mov R0, __literal_string_42
  mov [BP-207], R0
  lea R0, [BP-209]
  mov R1, [R0+0]
  mov [SP+4], R1
  mov R1, [R0+1]
  mov [SP+5], R1
  mov R1, [R0+2]
  mov [SP+6], R1
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_cat
  lea R0, [BP-212]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [global_gTOTALWINS_iA_s0]
  mov [BP-255], R0
  mov R1, global_gTOTALWINS_iA_s0
  mov [SP], R1
  mov R1, 2
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-255]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-255], R0
  lea R0, [BP-215]
  mov [SP], R0
  mov R0, [BP-255]
  mov [SP+1], R0
  call __function_bas_istr
  lea R0, [BP-215]
  lea R1, [BP-257]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  lea R0, [BP-218]
  mov [SP], R0
  mov R0, 2
  mov [SP+4], R0
  mov R0, -1
  mov [SP+5], R0
  mov R0, [BP-257]
  mov [SP+1], R0
  mov R0, [BP-256]
  mov [SP+2], R0
  mov R0, [BP-255]
  mov [SP+3], R0
  call __function_bas_mid
  lea R0, [BP-218]
  lea R1, [BP-257]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  lea R0, [BP-221]
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  mov R0, [BP-257]
  mov [SP+4], R0
  mov R0, [BP-256]
  mov [SP+5], R0
  mov R0, [BP-255]
  mov [SP+6], R0
  call __function_bas_cat
  lea R0, [BP-221]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_687:
.do_688_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_689_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_689_end:
  mov R0, 36
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_688_continue:
.do_688_end:
  jmp .user_label_165
.user_label_690:
.user_label_691:
  mov R0, [global_gPYJ_i_s0]
  iadd R0, 1
  mov [global_gPYTOSSER_i_s0], R0
.user_label_692:
.user_label_693:
.user_label_694:
  mov R0, [global_gPYTOSSER_i_s0]
  mov [global_gDSPLAYER_i_s0], R0
.user_label_695:
  mov R0, [global_gGORILLAX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAX_iA_s0
  mov [SP], R1
  mov R1, [global_gPYTOSSER_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov [global_gDSX_i_s0], R0
.user_label_696:
  mov R0, [global_gGORILLAY_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAY_iA_s0
  mov [SP], R1
  mov R1, [global_gPYTOSSER_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov [global_gDSY_i_s0], R0
.user_label_697:
.do_698_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_699_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_699_end:
  mov R0, 37
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_698_continue:
.do_698_end:
  jmp .user_label_746
.user_label_700:
.user_label_701:
  mov R0, [global_gDSRESULT_i_s0]
  mov [global_gPYHIT_i_s0], R0
.user_label_702:
  mov R0, [global_gDSPLAYER_i_s0]
  mov [global_gPYTOSSER_i_s0], R0
.user_label_703:
.user_label_704:
  mov R0, [global_gSUNHIT_i_s0]
  jf R0, .if_705_end
.user_label_706:
  mov R0, [global_gSUNHAPPY_i_s0]
  mov [global_gSNMOUTH_i_s0], R0
.do_707_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_708_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_708_end:
  mov R0, 38
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_707_continue:
.do_707_end:
  jmp .user_label_481
.user_label_709:
.user_label_710:
.if_705_end:
.user_label_711:
.user_label_712:
  mov R0, [global_gPYHIT_i_s0]
  mov R1, [global_gTRUE_i_s0]
  ieq R0, R1
  jf R0, .if_713_end
  mov R0, [global_gTOTALWINS_iA_s0]
  mov [BP-252], R0
  mov R1, global_gTOTALWINS_iA_s0
  mov [SP], R1
  mov R1, [global_gPYTOSSER_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  iadd R0, 1
  mov R1, [global_gTOTALWINS_iA_s0]
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, global_gTOTALWINS_iA_s0
  mov [SP], R2
  mov R2, [global_gPYTOSSER_i_s0]
  mov [SP+1], R2
  call __function_bas_ix1
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  iadd R1, R2
  mov [R1], R0
.if_713_end:
.user_label_714:
.for_679_continue:
  jmp .for_679_start
.for_679_end:
.user_label_715:
  mov R0, 0x3F800000
  mov [global_gRST_s_s0], R0
.do_716_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_717_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_717_end:
  mov R0, 39
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_716_continue:
.do_716_end:
  jmp .user_label_173
.user_label_718:
.user_label_719:
.for_662_continue:
  mov R0, [global_gPYROUND_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gPYROUND_i_s0], R1
  jmp .for_662_start
.for_662_end:
.user_label_720:
.user_label_721:
  mov R0, 0
  mov [SP], R0
  call __function_bas_screen
.user_label_722:
  mov R0, 1
  mov [SP], R0
  mov R0, 7
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function_bas_color
.user_label_723:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_724:
  mov R0, 8
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 10
  mov [BP-203], R0
  mov R0, 0
  mov [BP-202], R0
  mov R0, __literal_string_43
  mov [BP-201], R0
  lea R0, [BP-203]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_725_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_726_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_726_end:
  mov R0, 40
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_725_continue:
.do_725_end:
  jmp .user_label_165
.user_label_727:
.user_label_728:
  mov R0, 10
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 6
  mov [BP-206], R0
  mov R0, 0
  mov [BP-205], R0
  mov R0, __literal_string_44
  mov [BP-204], R0
  lea R0, [BP-206]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_729_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_730_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_730_end:
  mov R0, 41
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_729_continue:
.do_729_end:
  jmp .user_label_165
.user_label_731:
.user_label_732:
  mov R0, 1
  mov [SP], R0
  mov R0, 11
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 30
  mov [SP+3], R0
  call __function_bas_locate
  mov R0, global_gPLAYER1_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  mov R0, 50
  mov [SP], R0
  call __function_bas_ptab
  mov R0, [global_gTOTALWINS_iA_s0]
  mov [BP-252], R0
  mov R1, global_gTOTALWINS_iA_s0
  mov [SP], R1
  mov R1, 1
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_pi
  call __function_bas_pnl
.user_label_733:
  mov R0, 1
  mov [SP], R0
  mov R0, 12
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 30
  mov [SP+3], R0
  call __function_bas_locate
  mov R0, global_gPLAYER2_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  mov R0, 50
  mov [SP], R0
  call __function_bas_ptab
  mov R0, [global_gTOTALWINS_iA_s0]
  mov [BP-252], R0
  mov R1, global_gTOTALWINS_iA_s0
  mov [SP], R1
  mov R1, 2
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_pi
  call __function_bas_pnl
.user_label_734:
  mov R0, 24
  mov [global_gCTROW_i_s0], R0
  mov R0, global_gCTTEXT_S_s0
  mov [SP], R0
  mov R0, 25
  mov [BP-209], R0
  mov R0, 0
  mov [BP-208], R0
  mov R0, __literal_string_17
  mov [BP-207], R0
  lea R0, [BP-209]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.do_735_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_736_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_736_end:
  mov R0, 42
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_735_continue:
.do_735_end:
  jmp .user_label_165
.user_label_737:
.user_label_738:
.do_739_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_740_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_740_end:
  mov R0, 43
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_739_continue:
.do_739_end:
  jmp .user_label_232
.user_label_741:
.user_label_742:
  mov R0, 1
  mov [SP], R0
  mov R0, 7
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function_bas_color
.user_label_743:
  mov R0, 0x80000000
  mov [SP], R0
  call __function_bas_cls
.user_label_744:
  jmp .user_label_1046
.user_label_745:
.user_label_746:
.user_label_747:
.user_label_748:
.user_label_749:
  mov R0, [global_gDSPLAYER_i_s0]
  ieq R0, 1
  jf R0, .if_750_else
.user_label_751:
  mov R0, 1
  mov [global_gDSCOL_i_s0], R0
.user_label_752:
  jmp .if_750_end
.if_750_else:
.user_label_753:
  mov R0, 66
  mov [global_gDSCOL_i_s0], R0
.user_label_754:
.if_750_end:
.user_label_755:
  mov R0, 1
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, [global_gDSCOL_i_s0]
  mov [SP+3], R0
  call __function_bas_locate
.user_label_756:
  mov R0, 6
  mov [BP-212], R0
  mov R0, 0
  mov [BP-211], R0
  mov R0, __literal_string_45
  mov [BP-210], R0
  lea R0, [BP-212]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_757:
  mov R0, 2
  mov [global_gGNROW_i_s0], R0
  mov R0, [global_gDSCOL_i_s0]
  iadd R0, 7
  mov [global_gGNCOL_i_s0], R0
.do_758_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_759_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_759_end:
  mov R0, 44
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_758_continue:
.do_758_end:
  jmp .user_label_800
.user_label_760:
.user_label_761:
  mov R0, [global_gGNRESULT_s_s0]
  mov [global_gDSANGLE_s_s0], R0
.user_label_762:
  mov R0, 1
  mov [SP], R0
  mov R0, 3
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, [global_gDSCOL_i_s0]
  mov [SP+3], R0
  call __function_bas_locate
.user_label_763:
  mov R0, 9
  mov [BP-215], R0
  mov R0, 0
  mov [BP-214], R0
  mov R0, __literal_string_46
  mov [BP-213], R0
  lea R0, [BP-215]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_764:
  mov R0, 3
  mov [global_gGNROW_i_s0], R0
  mov R0, [global_gDSCOL_i_s0]
  iadd R0, 10
  mov [global_gGNCOL_i_s0], R0
.do_765_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_766_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_766_end:
  mov R0, 45
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_765_continue:
.do_765_end:
  jmp .user_label_800
.user_label_767:
.user_label_768:
  mov R0, [global_gGNRESULT_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gDSVELOCITY_i_s0], R0
.user_label_769:
  mov R0, [global_gDSPLAYER_i_s0]
  ieq R0, 2
  jf R0, .if_770_end
  mov R0, 0x43340000
  mov R1, [global_gDSANGLE_s_s0]
  fsub R0, R1
  mov [global_gDSANGLE_s_s0], R0
.if_770_end:
.user_label_771:
.user_label_772:
  mov R0, 1
  mov [global_gDSI_i_s0], R0
  mov R0, 4
  mov [BP-83], R0
.for_773_start:
  mov R0, [global_gDSI_i_s0]
  mov R1, [BP-83]
  ile R0, R1
  jf R0, .for_773_end
.user_label_774:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gDSI_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_locate
.user_label_775:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-218]
  mov [SP], R0
  mov R0, 30
  mov [SP+1], R0
  call __function_bas_space
  lea R0, [BP-218]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_ps
  call __function_bas_pend
.user_label_776:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gDSI_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 50
  mov [SP+3], R0
  call __function_bas_locate
.user_label_777:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-221]
  mov [SP], R0
  mov R0, 30
  mov [SP+1], R0
  call __function_bas_space
  lea R0, [BP-221]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_ps
  call __function_bas_pend
.user_label_778:
.for_773_continue:
  mov R0, [global_gDSI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gDSI_i_s0], R1
  jmp .for_773_start
.for_773_end:
.user_label_779:
.user_label_780:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gSUNHIT_i_s0], R0
.user_label_781:
  mov R0, [global_gDSX_i_s0]
  mov [global_gPSX_i_s0], R0
  mov R0, [global_gDSY_i_s0]
  mov [global_gPSY_i_s0], R0
  mov R0, [global_gDSANGLE_s_s0]
  mov [global_gPSANGLE_s_s0], R0
  mov R0, [global_gDSVELOCITY_i_s0]
  mov [global_gPSVEL_i_s0], R0
  mov R0, [global_gDSPLAYER_i_s0]
  mov [global_gPSPLAYER_i_s0], R0
.user_label_782:
.do_783_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_784_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_784_end:
  mov R0, 46
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_783_continue:
.do_783_end:
  jmp .user_label_838
.user_label_785:
.user_label_786:
  mov R0, [global_gPSRESULT_i_s0]
  ieq R0, 0
  jf R0, .if_787_else
.user_label_788:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gDSRESULT_i_s0], R0
.user_label_789:
  jmp .if_787_end
.if_787_else:
.user_label_790:
  mov R0, [global_gTRUE_i_s0]
  mov [global_gDSRESULT_i_s0], R0
.user_label_791:
  mov R0, [global_gPSRESULT_i_s0]
  mov R1, [global_gDSPLAYER_i_s0]
  ieq R0, R1
  jf R0, .if_792_end
  mov R0, 3
  mov R1, [global_gDSPLAYER_i_s0]
  isub R0, R1
  mov [global_gDSPLAYER_i_s0], R0
.if_792_end:
.user_label_793:
  mov R0, [global_gDSPLAYER_i_s0]
  mov [global_gVDPLAYER_i_s0], R0
.do_794_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_795_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_795_end:
  mov R0, 47
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_794_continue:
.do_794_end:
  jmp .user_label_1028
.user_label_796:
.user_label_797:
.if_787_end:
.user_label_798:
  jmp .user_label_1046
.user_label_799:
.user_label_800:
.user_label_801:
.user_label_802:
  mov R0, global_gGNTEXT_S_s0
  mov [SP], R0
  mov R0, 0
  mov [BP-218], R0
  mov R0, 0
  mov [BP-217], R0
  mov R0, __literal_string_0
  mov [BP-216], R0
  lea R0, [BP-218]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_803:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gGNDONE_i_s0], R0
.user_label_804:
.for_805_start:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-221]
  mov [SP], R0
  call __function_bas_inkey
  lea R0, [BP-221]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, 0
  mov [BP-224], R0
  mov R0, 0
  mov [BP-223], R0
  mov R0, __literal_string_0
  mov [BP-222], R0
  lea R0, [BP-224]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_scmp
  ine R0, 0
  jf R0, .for_805_end
.user_label_806:
.for_805_continue:
  jmp .for_805_start
.for_805_end:
.user_label_807:
.for_808_start:
  mov R0, [global_gGNDONE_i_s0]
  not R0
  jf R0, .for_808_end
.user_label_809:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gGNROW_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, [global_gGNCOL_i_s0]
  mov [SP+3], R0
  call __function_bas_locate
.user_label_810:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  lea R0, [BP-227]
  mov [SP], R0
  mov R0, 95
  mov [SP+1], R0
  call __function_bas_chr
  lea R0, [BP-227]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, [BP-254]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP+2], R0
  call __function_bas_ps
  mov R0, 4
  mov [BP-230], R0
  mov R0, 0
  mov [BP-229], R0
  mov R0, __literal_string_47
  mov [BP-228], R0
  lea R0, [BP-230]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_811:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-233]
  mov [SP], R0
  call __function_bas_inkey
  lea R0, [BP-233]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gGNKEY_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_812:
  lea R0, [BP-86]
  mov [SP], R0
  mov R0, global_gGNKEY_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
  lea R0, [BP-86]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [BP-236], R0
  mov R0, 0
  mov [BP-235], R0
  mov R0, __literal_string_48
  mov [BP-234], R0
  lea R0, [BP-236]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ige R0, 0
  jf R0, .if_813_else
  lea R0, [BP-86]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [BP-239], R0
  mov R0, 0
  mov [BP-238], R0
  mov R0, __literal_string_49
  mov [BP-237], R0
  lea R0, [BP-239]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ile R0, 0
  jf R0, .if_813_else
.user_label_814:
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-242]
  mov [SP], R0
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, global_gGNKEY_S_s0
  mov R1, [R0+0]
  mov [SP+4], R1
  mov R1, [R0+1]
  mov [SP+5], R1
  mov R1, [R0+2]
  mov [SP+6], R1
  call __function_bas_cat
  lea R0, [BP-242]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gGNTEXT_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.user_label_815:
  jmp .if_813_end
.if_813_else:
  lea R0, [BP-86]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, 1
  mov [BP-242], R0
  mov R0, 0
  mov [BP-241], R0
  mov R0, __literal_string_50
  mov [BP-240], R0
  lea R0, [BP-242]
  mov R1, [R0+0]
  mov [SP+3], R1
  mov R1, [R0+1]
  mov [SP+4], R1
  mov R1, [R0+2]
  mov [SP+5], R1
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_816_else
.user_label_817:
  mov R0, 1
  mov [SP], R0
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, 1
  mov [BP-245], R0
  mov R0, 0
  mov [BP-244], R0
  mov R0, __literal_string_50
  mov [BP-243], R0
  lea R0, [BP-245]
  mov R1, [R0+0]
  mov [SP+4], R1
  mov R1, [R0+1]
  mov [SP+5], R1
  mov R1, [R0+2]
  mov [SP+6], R1
  call __function_bas_instr
  ieq R0, 0
  jf R0, .if_818_end
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  lea R0, [BP-248]
  mov [SP], R0
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, global_gGNKEY_S_s0
  mov R1, [R0+0]
  mov [SP+4], R1
  mov R1, [R0+1]
  mov [SP+5], R1
  mov R1, [R0+2]
  mov [SP+6], R1
  call __function_bas_cat
  lea R0, [BP-248]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gGNTEXT_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.if_818_end:
.user_label_819:
  jmp .if_816_end
.if_816_else:
  lea R0, [BP-245]
  mov [SP], R0
  mov R0, 13
  mov [SP+1], R0
  call __function_bas_chr
  lea R0, [BP-245]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  lea R0, [BP-86]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, [BP-254]
  mov [SP+3], R0
  mov R0, [BP-253]
  mov [SP+4], R0
  mov R0, [BP-252]
  mov [SP+5], R0
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_820_else
.user_label_821:
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_val
  mov R1, 0x43B40000
  fgt R0, R1
  jf R0, .if_822_else
.user_label_823:
  mov R0, global_gGNTEXT_S_s0
  mov [SP], R0
  mov R0, 0
  mov [BP-248], R0
  mov R0, 0
  mov [BP-247], R0
  mov R0, __literal_string_0
  mov [BP-246], R0
  lea R0, [BP-248]
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  call __function_bas_sset
.user_label_824:
  jmp .if_822_end
.if_822_else:
.user_label_825:
  mov R0, [global_gTRUE_i_s0]
  mov [global_gGNDONE_i_s0], R0
.user_label_826:
.if_822_end:
.user_label_827:
  jmp .if_820_end
.if_820_else:
  lea R0, [BP-248]
  mov [SP], R0
  mov R0, 8
  mov [SP+1], R0
  call __function_bas_chr
  lea R0, [BP-248]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  lea R0, [BP-86]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  mov R0, [BP-254]
  mov [SP+3], R0
  mov R0, [BP-253]
  mov [SP+4], R0
  mov R0, [BP-252]
  mov [SP+5], R0
  call __function_bas_scmp
  ieq R0, 0
  jf R0, .if_828_end
.user_label_829:
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_len
  igt R0, 0
  jf R0, .if_830_end
  mov R0, [BP-1]
  mov [global_bas_tmp_top], R0
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_len
  isub R0, 1
  mov [BP-252], R0
  lea R0, [BP-251]
  mov [SP], R0
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+1], R1
  mov R1, [R0+1]
  mov [SP+2], R1
  mov R1, [R0+2]
  mov [SP+3], R1
  mov R0, [BP-252]
  mov [SP+4], R0
  call __function_bas_left
  lea R0, [BP-251]
  lea R1, [BP-254]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, global_gGNTEXT_S_s0
  mov [SP], R0
  mov R0, [BP-254]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-252]
  mov [SP+3], R0
  call __function_bas_sset
.if_830_end:
.user_label_831:
.if_828_end:
.if_820_end:
.if_816_end:
.if_813_end:
.user_label_832:
.for_808_continue:
  jmp .for_808_start
.for_808_end:
.user_label_833:
  mov R0, 1
  mov [SP], R0
  mov R0, [global_gGNROW_i_s0]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, [global_gGNCOL_i_s0]
  mov [SP+3], R0
  call __function_bas_locate
.user_label_834:
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  mov R0, 1
  mov [BP-227], R0
  mov R0, 0
  mov [BP-226], R0
  mov R0, __literal_string_21
  mov [BP-225], R0
  lea R0, [BP-227]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_ps
  call __function_bas_pend
.user_label_835:
  mov R0, global_gGNTEXT_S_s0
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_val
  mov [global_gGNRESULT_s_s0], R0
.user_label_836:
  jmp .user_label_1046
.user_label_837:
.user_label_838:
.user_label_839:
.user_label_840:
.user_label_841:
.user_label_842:
.user_label_843:
  mov R0, [global_gPSANGLE_s_s0]
  mov [SP], R0
  mov R0, 0x43340000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov R1, [global_gPI_s_s0]
  fmul R0, R1
  mov [global_gPSANGLE_s_s0], R0
.user_label_844:
  mov R0, [global_gPSANGLE_s_s0]
  mov [SP], R0
  call __function_cosf
  mov R1, [global_gPSVEL_i_s0]
  cif R1
  fmul R0, R1
  mov [global_gINITXVEL_s_s0], R0
.user_label_845:
  mov R0, [global_gPSANGLE_s_s0]
  mov [SP], R0
  call __function_sinf
  mov R1, [global_gPSVEL_i_s0]
  cif R1
  fmul R0, R1
  mov [global_gINITYVEL_s_s0], R0
.user_label_846:
  mov R0, [global_gPSX_i_s0]
  cif R0
  mov [global_gOLDX_s_s0], R0
.user_label_847:
  mov R0, [global_gPSY_i_s0]
  cif R0
  mov [global_gOLDY_s_s0], R0
.user_label_848:
.user_label_849:
  mov R0, [global_gPSPLAYER_i_s0]
  ieq R0, 1
  jf R0, .if_850_else
.user_label_851:
  mov R0, [global_gPSX_i_s0]
  mov [SP], R0
  mov R0, [global_gPSY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_852:
  jmp .if_850_end
.if_850_else:
.user_label_853:
  mov R0, [global_gPSX_i_s0]
  mov [SP], R0
  mov R0, [global_gPSY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_854:
.if_850_end:
.user_label_855:
  mov R0, 22
  mov [BP-230], R0
  mov R0, 0
  mov [BP-229], R0
  mov R0, __literal_string_51
  mov [BP-228], R0
  lea R0, [BP-230]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_856:
  mov R0, 0x3DCCCCCD
  mov [global_gRST_s_s0], R0
.do_857_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_858_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_858_end:
  mov R0, 48
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_857_continue:
.do_857_end:
  jmp .user_label_173
.user_label_859:
.user_label_860:
  mov R0, [global_gPSX_i_s0]
  mov [SP], R0
  mov R0, [global_gPSY_i_s0]
  mov [SP+1], R0
  mov R0, global_gGORD_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  call __function_bas_put
.user_label_861:
  mov R0, 4
  mov [global_gADJUST_i_s0], R0
.user_label_862:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gIMPACT_i_s0], R0
.user_label_863:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gSHOTINSUN_i_s0], R0
.user_label_864:
  mov R0, [global_gTRUE_i_s0]
  mov [global_gONSCREEN_i_s0], R0
.user_label_865:
  mov R0, 0
  mov [global_gPLAYERHIT_i_s0], R0
.user_label_866:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gNEEDERASE_i_s0], R0
.user_label_867:
  mov R0, 0x00000000
  mov [global_gT_s_s0], R0
.user_label_868:
  mov R0, 0x00000000
  mov [global_gX_s_s0], R0
.user_label_869:
  mov R0, 0x00000000
  mov [global_gY_s_s0], R0
.user_label_870:
  mov R0, 0
  mov [global_gPOINTVAL_i_s0], R0
.user_label_871:
  mov R0, 0
  mov [global_gROT_i_s0], R0
.user_label_872:
  mov R0, 0
  mov [global_gOLDROT_i_s0], R0
.user_label_873:
  mov R0, [global_gPSX_i_s0]
  mov [global_gSTARTXPOS_i_s0], R0
.user_label_874:
  mov R0, [global_gPSY_i_s0]
  mov R1, [global_gADJUST_i_s0]
  isub R0, R1
  isub R0, 3
  mov [global_gSTARTYPOS_i_s0], R0
.user_label_875:
  mov R0, [global_gPSPLAYER_i_s0]
  ieq R0, 2
  jf R0, .if_876_else
.user_label_877:
  mov R0, [global_gSTARTXPOS_i_s0]
  iadd R0, 25
  mov [global_gSTARTXPOS_i_s0], R0
.user_label_878:
  mov R0, 4
  mov [global_gDIRECTION_i_s0], R0
.user_label_879:
  jmp .if_876_end
.if_876_else:
.user_label_880:
  mov R0, -4
  mov [global_gDIRECTION_i_s0], R0
.user_label_881:
.if_876_end:
.user_label_882:
.user_label_883:
  mov R0, [global_gPSVEL_i_s0]
  ilt R0, 2
  jf R0, .if_884_end
.user_label_885:
  mov R0, [global_gPSX_i_s0]
  cif R0
  mov [global_gX_s_s0], R0
.user_label_886:
  mov R0, [global_gPSY_i_s0]
  cif R0
  mov [global_gY_s_s0], R0
.user_label_887:
  mov R0, [global_gOBJECTCOLOR_i_s0]
  mov [global_gPOINTVAL_i_s0], R0
.user_label_888:
.if_884_end:
.user_label_889:
.for_890_start:
  mov R0, [global_gIMPACT_i_s0]
  not R0
  mov R1, [global_gONSCREEN_i_s0]
  and R0, R1
  jf R0, .for_890_end
.user_label_891:
  mov R0, 0x3CA3D70A
  mov [global_gRST_s_s0], R0
.do_892_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_893_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_893_end:
  mov R0, 49
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_892_continue:
.do_892_end:
  jmp .user_label_173
.user_label_894:
.user_label_895:
  mov R0, [global_gNEEDERASE_i_s0]
  jf R0, .if_896_end
.user_label_897:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gNEEDERASE_i_s0], R0
.user_label_898:
  mov R0, [global_gOLDX_s_s0]
  mov [global_gDBX_s_s0], R0
  mov R0, [global_gOLDY_s_s0]
  mov [global_gDBY_s_s0], R0
  mov R0, [global_gOLDROT_i_s0]
  mov [global_gDBROT_i_s0], R0
  mov R0, [global_gFALSE_i_s0]
  mov [global_gDBDRAW_i_s0], R0
.do_899_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_900_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_900_end:
  mov R0, 50
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_899_continue:
.do_899_end:
  jmp .user_label_514
.user_label_901:
.user_label_902:
.if_896_end:
.user_label_903:
  mov R0, [global_gSTARTXPOS_i_s0]
  cif R0
  mov R1, [global_gINITXVEL_s_s0]
  mov R2, [global_gT_s_s0]
  fmul R1, R2
  fadd R0, R1
  mov R1, 0x3F000000
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, [global_gWIND_i_s0]
  cif R2
  mov [SP], R2
  mov R2, 0x40A00000
  mov [SP+1], R2
  call __function_bas_fdiv
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  fmul R1, R2
  mov R2, [global_gT_s_s0]
  fmul R1, R2
  mov R2, [global_gT_s_s0]
  fmul R1, R2
  fadd R0, R1
  mov [global_gX_s_s0], R0
.user_label_904:
  mov R0, [global_gSTARTYPOS_i_s0]
  cif R0
  mov R1, 0xBF800000
  mov R2, [global_gINITYVEL_s_s0]
  mov R3, [global_gT_s_s0]
  fmul R2, R3
  fmul R1, R2
  mov R2, 0x3F000000
  mov R3, [global_gGRAVITY_s_s0]
  fmul R2, R3
  mov R3, [global_gT_s_s0]
  fmul R2, R3
  mov R3, [global_gT_s_s0]
  fmul R2, R3
  fadd R1, R2
  mov [BP-252], R0
  mov [BP-253], R1
  mov R2, [global_gSCRHEIGHT_i_s0]
  cif R2
  mov [SP], R2
  mov R2, 0x43AF0000
  mov [SP+1], R2
  call __function_bas_fdiv
  mov R2, R0
  mov R0, [BP-252]
  mov R1, [BP-253]
  fmul R1, R2
  fadd R0, R1
  mov [global_gY_s_s0], R0
.user_label_905:
  mov R0, [global_gX_s_s0]
  mov R1, [global_gSCRWIDTH_i_s0]
  isub R1, 10
  cif R1
  fge R0, R1
  imul R0, -1
  mov R1, [global_gX_s_s0]
  mov R2, 0x40400000
  fle R1, R2
  imul R1, -1
  or R0, R1
  mov R1, [global_gY_s_s0]
  mov R2, [global_gSCRHEIGHT_i_s0]
  isub R2, 3
  cif R2
  fge R1, R2
  imul R1, -1
  or R0, R1
  jf R0, .if_906_end
  mov R0, [global_gFALSE_i_s0]
  mov [global_gONSCREEN_i_s0], R0
.if_906_end:
.user_label_907:
  mov R0, [global_gONSCREEN_i_s0]
  mov R1, [global_gY_s_s0]
  mov R2, 0x00000000
  fgt R1, R2
  imul R1, -1
  and R0, R1
  jf R0, .if_908_end
.user_label_909:
  mov R0, 0
  mov [global_gLOOKY_i_s0], R0
.user_label_910:
  mov R0, 8
  mov R1, 2
  mov R2, [global_gPSPLAYER_i_s0]
  isub R1, R2
  imul R0, R1
  mov [global_gLOOKX_i_s0], R0
.user_label_911:
.for_912_start:
.user_label_913:
  mov R0, [global_gX_s_s0]
  mov R1, [global_gLOOKX_i_s0]
  cif R1
  fadd R0, R1
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gY_s_s0]
  mov R1, [global_gLOOKY_i_s0]
  cif R1
  fadd R0, R1
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_point
  mov [global_gPOINTVAL_i_s0], R0
.user_label_914:
  mov R0, [global_gPOINTVAL_i_s0]
  ieq R0, 0
  jf R0, .if_915_else
.user_label_916:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gIMPACT_i_s0], R0
.user_label_917:
  mov R0, [global_gSHOTINSUN_i_s0]
  mov R1, [global_gTRUE_i_s0]
  ieq R0, R1
  jf R0, .if_918_end
.user_label_919:
  mov R0, [global_gSCRWIDTH_i_s0]
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  call __function_bas_idiv
  cif R0
  mov R1, [global_gX_s_s0]
  fsub R0, R1
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_fabsf
  mov R1, 0x41A00000
  fgt R0, R1
  jt R0, .skip_95
  mov R0, [global_gY_s_s0]
  mov R1, [global_gSUNHT_i_s0]
  cif R1
  fgt R0, R1
  jf R0, .if_920_end
.skip_95:
  mov R0, [global_gFALSE_i_s0]
  mov [global_gSHOTINSUN_i_s0], R0
.if_920_end:
.user_label_921:
.if_918_end:
.user_label_922:
  jmp .if_915_end
.if_915_else:
  mov R0, [global_gPOINTVAL_i_s0]
  mov R1, [global_gSUNATTR_i_s0]
  ieq R0, R1
  jf R0, .if_923_else
  mov R0, [global_gY_s_s0]
  mov R1, [global_gSUNHT_i_s0]
  cif R1
  flt R0, R1
  jf R0, .if_923_else
.user_label_924:
  mov R0, [global_gSUNHIT_i_s0]
  not R0
  jf R0, .if_925_end
.user_label_926:
  mov R0, [global_gSUNSHOCK_i_s0]
  mov [global_gSNMOUTH_i_s0], R0
.do_927_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_928_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_928_end:
  mov R0, 51
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_927_continue:
.do_927_end:
  jmp .user_label_481
.user_label_929:
.user_label_930:
.if_925_end:
.user_label_931:
  mov R0, [global_gTRUE_i_s0]
  mov [global_gSUNHIT_i_s0], R0
.user_label_932:
  mov R0, [global_gTRUE_i_s0]
  mov [global_gSHOTINSUN_i_s0], R0
.user_label_933:
  jmp .if_923_end
.if_923_else:
.user_label_934:
  mov R0, [global_gTRUE_i_s0]
  mov [global_gIMPACT_i_s0], R0
.user_label_935:
.if_923_end:
.if_915_end:
.user_label_936:
  mov R0, [global_gLOOKX_i_s0]
  mov R1, [global_gDIRECTION_i_s0]
  iadd R0, R1
  mov [global_gLOOKX_i_s0], R0
.user_label_937:
  mov R0, [global_gLOOKY_i_s0]
  iadd R0, 6
  mov [global_gLOOKY_i_s0], R0
.user_label_938:
  mov R0, [global_gIMPACT_i_s0]
  mov R1, [global_gLOOKX_i_s0]
  ine R1, 4
  imul R1, -1
  or R0, R1
  jf R0, .if_939_end
  jmp .for_912_end
.if_939_end:
.for_912_continue:
  jmp .for_912_start
.for_912_end:
.user_label_940:
.user_label_941:
  mov R0, [global_gSHOTINSUN_i_s0]
  not R0
  mov R1, [global_gIMPACT_i_s0]
  not R1
  and R0, R1
  jf R0, .if_942_end
.user_label_943:
  mov R0, [global_gT_s_s0]
  mov R1, 0x41200000
  fmul R0, R1
  mov R1, 0x3F000000
  fadd R0, R1
  mov [SP], R0
  call __function_floorf
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, 4
  mov [SP+1], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_mod
  mov [global_gROT_i_s0], R0
.user_label_944:
  mov R0, [global_gX_s_s0]
  mov [global_gDBX_s_s0], R0
  mov R0, [global_gY_s_s0]
  mov [global_gDBY_s_s0], R0
  mov R0, [global_gROT_i_s0]
  mov [global_gDBROT_i_s0], R0
  mov R0, [global_gTRUE_i_s0]
  mov [global_gDBDRAW_i_s0], R0
.do_945_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_946_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_946_end:
  mov R0, 52
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_945_continue:
.do_945_end:
  jmp .user_label_514
.user_label_947:
.user_label_948:
  mov R0, [global_gTRUE_i_s0]
  mov [global_gNEEDERASE_i_s0], R0
.user_label_949:
.if_942_end:
.user_label_950:
  mov R0, [global_gX_s_s0]
  mov [global_gOLDX_s_s0], R0
.user_label_951:
  mov R0, [global_gY_s_s0]
  mov [global_gOLDY_s_s0], R0
.user_label_952:
  mov R0, [global_gROT_i_s0]
  mov [global_gOLDROT_i_s0], R0
.user_label_953:
.if_908_end:
.user_label_954:
  mov R0, [global_gT_s_s0]
  mov R1, 0x3DCCCCCD
  fadd R0, R1
  mov [global_gT_s_s0], R0
.user_label_955:
.for_890_continue:
  jmp .for_890_start
.for_890_end:
.user_label_956:
  mov R0, [global_gPOINTVAL_i_s0]
  mov R1, [global_gOBJECTCOLOR_i_s0]
  ine R0, R1
  imul R0, -1
  mov R1, [global_gIMPACT_i_s0]
  and R0, R1
  jf R0, .if_957_else
.user_label_958:
  mov R0, [global_gX_s_s0]
  mov R1, [global_gADJUST_i_s0]
  cif R1
  fadd R0, R1
  mov [global_gDXX_s_s0], R0
  mov R0, [global_gY_s_s0]
  mov R1, [global_gADJUST_i_s0]
  cif R1
  fadd R0, R1
  mov [global_gDXY_s_s0], R0
.do_959_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_960_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_960_end:
  mov R0, 53
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_959_continue:
.do_959_end:
  jmp .user_label_973
.user_label_961:
.user_label_962:
  jmp .if_957_end
.if_957_else:
  mov R0, [global_gPOINTVAL_i_s0]
  mov R1, [global_gOBJECTCOLOR_i_s0]
  ieq R0, R1
  jf R0, .if_963_end
.user_label_964:
  mov R0, [global_gX_s_s0]
  mov [global_gEGX_s_s0], R0
  mov R0, [global_gY_s_s0]
  mov [global_gEGY_s_s0], R0
.do_965_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_966_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_966_end:
  mov R0, 54
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_965_continue:
.do_965_end:
  jmp .user_label_993
.user_label_967:
.user_label_968:
  mov R0, [global_gEGRESULT_i_s0]
  mov [global_gPLAYERHIT_i_s0], R0
.user_label_969:
.if_963_end:
.if_957_end:
.user_label_970:
  mov R0, [global_gPLAYERHIT_i_s0]
  mov [global_gPSRESULT_i_s0], R0
.user_label_971:
  jmp .user_label_1046
.user_label_972:
.user_label_973:
.user_label_974:
  mov R0, 14
  mov [BP-233], R0
  mov R0, 0
  mov [BP-232], R0
  mov R0, __literal_string_52
  mov [BP-231], R0
  lea R0, [BP-233]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_975:
  mov R0, [global_gSCRHEIGHT_i_s0]
  cif R0
  mov [SP], R0
  mov R0, 0x42480000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [BP-252], R0
  mov R0, [BP-252]
  mov [SP], R0
  call __function_bas_cint
  mov [global_gDXRADIUS_i_s0], R0
.user_label_976:
  mov R0, 0x3F000000
  mov [global_gDXINC_s_s0], R0
.user_label_977:
  mov R0, 0x00000000
  mov [global_gDXC_s_s0], R0
  mov R0, [global_gDXRADIUS_i_s0]
  cif R0
  mov [BP-87], R0
  mov R0, [global_gDXINC_s_s0]
  mov [BP-88], R0
.for_978_start:
  mov R0, [BP-88]
  mov R1, 0x00000000
  fge R0, R1
  jf R0, .cond_else_96
  mov R0, [global_gDXC_s_s0]
  mov R1, [BP-87]
  fle R0, R1
  jmp .cond_end_97
.cond_else_96:
  mov R0, [global_gDXC_s_s0]
  mov R1, [BP-87]
  fge R0, R1
.cond_end_97:
  jf R0, .for_978_end
.user_label_979:
  mov R0, [global_gDXX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDXY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, [global_gDXC_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-254], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gEXPLOSIONCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-254]
  mov [SP+2], R0
  call __function_bas_circle
.user_label_980:
.for_978_continue:
  mov R0, [global_gDXC_s_s0]
  mov R1, [BP-88]
  fadd R0, R1
  mov [global_gDXC_s_s0], R0
  jmp .for_978_start
.for_978_end:
.user_label_981:
.user_label_982:
  mov R0, [global_gDXRADIUS_i_s0]
  cif R0
  mov [global_gDXC_s_s0], R0
  mov R0, 0x00000000
  mov [BP-89], R0
  mov R0, [global_gDXINC_s_s0]
  xor R0, 0x80000000
  mov [BP-90], R0
.for_983_start:
  mov R0, [BP-90]
  mov R1, 0x00000000
  fge R0, R1
  jf R0, .cond_else_98
  mov R0, [global_gDXC_s_s0]
  mov R1, [BP-89]
  fle R0, R1
  jmp .cond_end_99
.cond_else_98:
  mov R0, [global_gDXC_s_s0]
  mov R1, [BP-89]
  fge R0, R1
.cond_end_99:
  jf R0, .for_983_end
.user_label_984:
  mov R0, [global_gDXX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gDXY_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, [global_gDXC_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-254], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gBACKATTR_i_s0]
  mov [SP+4], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-254]
  mov [SP+2], R0
  call __function_bas_circle
.user_label_985:
  mov R0, 0x3BA3D70A
  mov [global_gRST_s_s0], R0
.do_986_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_987_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_987_end:
  mov R0, 55
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_986_continue:
.do_986_end:
  jmp .user_label_173
.user_label_988:
.user_label_989:
.for_983_continue:
  mov R0, [global_gDXC_s_s0]
  mov R1, [BP-90]
  fadd R0, R1
  mov [global_gDXC_s_s0], R0
  jmp .for_983_start
.for_983_end:
.user_label_990:
.user_label_991:
  jmp .user_label_1046
.user_label_992:
.user_label_993:
.user_label_994:
.user_label_995:
  mov R0, 12
  mov [global_gEGYADJ_i_s0], R0
.user_label_996:
  mov R0, 5
  mov [global_gEGXADJ_i_s0], R0
.user_label_997:
  mov R0, [global_gSCRWIDTH_i_s0]
  cif R0
  mov [SP], R0
  mov R0, 0x43A00000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [global_gEGSCLX_s_s0], R0
.user_label_998:
  mov R0, [global_gSCRHEIGHT_i_s0]
  cif R0
  mov [SP], R0
  mov R0, 0x43480000
  mov [SP+1], R0
  call __function_bas_fdiv
  mov [global_gEGSCLY_s_s0], R0
.user_label_999:
  mov R0, [global_gEGX_s_s0]
  mov [BP-252], R0
  mov R1, [global_gSCRWIDTH_i_s0]
  cif R1
  mov [SP], R1
  mov R1, 0x40000000
  mov [SP+1], R1
  call __function_bas_fdiv
  mov R1, R0
  mov R0, [BP-252]
  flt R0, R1
  jf R0, .if_1000_else
  mov R0, 1
  mov [global_gEGRESULT_i_s0], R0
  jmp .if_1000_end
.if_1000_else:
  mov R0, 2
  mov [global_gEGRESULT_i_s0], R0
.if_1000_end:
.user_label_1001:
  mov R0, [global_gGORILLAX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAX_iA_s0
  mov [SP], R1
  mov R1, [global_gEGRESULT_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  cif R0
  mov R1, 0x40600000
  mov R2, [global_gEGSCLX_s_s0]
  fmul R1, R2
  fadd R0, R1
  mov R1, [global_gEGXADJ_i_s0]
  cif R1
  fadd R0, R1
  mov [global_gEGCX_s_s0], R0
.user_label_1002:
  mov R0, [global_gGORILLAY_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAY_iA_s0
  mov [SP], R1
  mov R1, [global_gEGRESULT_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  cif R0
  mov R1, 0x40E00000
  mov R2, [global_gEGSCLY_s_s0]
  fmul R1, R2
  fadd R0, R1
  mov R1, [global_gEGYADJ_i_s0]
  cif R1
  fadd R0, R1
  mov [global_gEGCY1_s_s0], R0
.user_label_1003:
  mov R0, [global_gGORILLAY_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAY_iA_s0
  mov [SP], R1
  mov R1, [global_gEGRESULT_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov R1, [global_gEGYADJ_i_s0]
  iadd R0, R1
  cif R0
  mov [global_gEGCY2_s_s0], R0
.user_label_1004:
  mov R0, [global_gGORILLAX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAX_iA_s0
  mov [SP], R1
  mov R1, [global_gEGRESULT_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  cif R0
  mov R1, 0x40E00000
  mov R2, [global_gEGSCLX_s_s0]
  fmul R1, R2
  fadd R0, R1
  mov [global_gEGLX1_s_s0], R0
.user_label_1005:
  mov R0, [global_gGORILLAX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAX_iA_s0
  mov [SP], R1
  mov R1, [global_gEGRESULT_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  cif R0
  mov [global_gEGLX2_s_s0], R0
.user_label_1006:
  mov R0, [global_gGORILLAY_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAY_iA_s0
  mov [SP], R1
  mov R1, [global_gEGRESULT_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  cif R0
  mov R1, 0x41100000
  mov R2, [global_gEGSCLY_s_s0]
  fmul R1, R2
  fadd R0, R1
  mov [global_gEGLY_s_s0], R0
.user_label_1007:
  mov R0, 14
  mov [BP-236], R0
  mov R0, 0
  mov [BP-235], R0
  mov R0, __literal_string_53
  mov [BP-234], R0
  lea R0, [BP-236]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_1008:
  mov R0, 1
  mov [global_gEGI_i_s0], R0
  mov R0, 0x41000000
  mov R1, [global_gEGSCLX_s_s0]
  fmul R0, R1
  mov [SP], R0
  call __function_bas_cint
  mov [BP-91], R0
.for_1009_start:
  mov R0, [global_gEGI_i_s0]
  mov R1, [BP-91]
  ile R0, R1
  jf R0, .for_1009_end
.user_label_1010:
  mov R0, [global_gEGCX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gEGCY1_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, [global_gEGI_i_s0]
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gEXPLOSIONCOLOR_i_s0]
  mov [SP+4], R0
  mov R0, 0
  mov [SP+5], R0
  mov R0, 0x00000000
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  mov R0, 0x00000000
  mov [SP+8], R0
  mov R0, 1
  mov [SP+9], R0
  mov R0, 0xBFC8F5C3
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_arc
.user_label_1011:
  mov R0, [global_gEGLX1_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gEGLY_s_s0]
  mov R1, [global_gEGI_i_s0]
  cif R1
  fsub R0, R1
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, [global_gEGLX2_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-254], R0
  mov R0, [global_gEGLY_s_s0]
  mov R1, [global_gEGI_i_s0]
  cif R1
  fsub R0, R1
  mov [SP], R0
  call __function_bas_cint
  mov [BP-255], R0
  mov R0, 1
  mov [SP], R0
  mov R0, 1
  mov [SP+5], R0
  mov R0, [global_gEXPLOSIONCOLOR_i_s0]
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  mov R0, [BP-252]
  mov [SP+1], R0
  mov R0, [BP-253]
  mov [SP+2], R0
  mov R0, [BP-254]
  mov [SP+3], R0
  mov R0, [BP-255]
  mov [SP+4], R0
  call __function_bas_line
.user_label_1012:
.for_1009_continue:
  mov R0, [global_gEGI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gEGI_i_s0], R1
  jmp .for_1009_start
.for_1009_end:
.user_label_1013:
.user_label_1014:
  mov R0, 1
  mov [global_gEGI_i_s0], R0
  mov R0, 0x41800000
  mov R1, [global_gEGSCLX_s_s0]
  fmul R0, R1
  mov [SP], R0
  call __function_bas_cint
  mov [BP-92], R0
.for_1015_start:
  mov R0, [global_gEGI_i_s0]
  mov R1, [BP-92]
  ile R0, R1
  jf R0, .for_1015_end
.user_label_1016:
  mov R0, [global_gEGI_i_s0]
  cif R0
  mov R1, 0x41000000
  mov R2, [global_gEGSCLX_s_s0]
  fmul R1, R2
  flt R0, R1
  jf R0, .if_1017_end
  mov R0, [global_gEGCX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gEGCY1_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, 0x41000000
  mov R1, [global_gEGSCLX_s_s0]
  fmul R0, R1
  mov R1, 0x3F800000
  fadd R0, R1
  mov R1, [global_gEGI_i_s0]
  cif R1
  fsub R0, R1
  mov [SP], R0
  call __function_bas_cint
  mov [BP-254], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gBACKATTR_i_s0]
  mov [SP+4], R0
  mov R0, 0
  mov [SP+5], R0
  mov R0, 0x00000000
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  mov R0, 0x00000000
  mov [SP+8], R0
  mov R0, 1
  mov [SP+9], R0
  mov R0, 0xBFC8F5C3
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-254]
  mov [SP+2], R0
  call __function_bas_arc
.if_1017_end:
.user_label_1018:
  mov R0, [global_gEGCX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gEGCY2_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, [global_gEGI_i_s0]
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  call __function_bas_mod
  iadd R0, 1
  mov [BP-254], R0
  mov R0, [global_gEGI_i_s0]
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, 0
  mov [SP+5], R0
  mov R0, 0x00000000
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  mov R0, 0x00000000
  mov [SP+8], R0
  mov R0, 1
  mov [SP+9], R0
  mov R0, 0xBFC8F5C3
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  mov R0, [BP-254]
  mov [SP+4], R0
  call __function_bas_arc
.user_label_1019:
.for_1015_continue:
  mov R0, [global_gEGI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gEGI_i_s0], R1
  jmp .for_1015_start
.for_1015_end:
.user_label_1020:
.user_label_1021:
  mov R0, 0x41C00000
  mov R1, [global_gEGSCLX_s_s0]
  fmul R0, R1
  mov [SP], R0
  call __function_bas_cint
  mov [global_gEGI_i_s0], R0
  mov R0, 1
  mov [BP-93], R0
  mov R0, -1
  mov [BP-94], R0
.for_1022_start:
  mov R0, [global_gEGI_i_s0]
  mov R1, [BP-93]
  ige R0, R1
  jf R0, .for_1022_end
.user_label_1023:
  mov R0, [global_gEGCX_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-252], R0
  mov R0, [global_gEGCY2_s_s0]
  mov [SP], R0
  call __function_bas_cint
  mov [BP-253], R0
  mov R0, [global_gEGI_i_s0]
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [global_gBACKATTR_i_s0]
  mov [SP+4], R0
  mov R0, 0
  mov [SP+5], R0
  mov R0, 0x00000000
  mov [SP+6], R0
  mov R0, 0
  mov [SP+7], R0
  mov R0, 0x00000000
  mov [SP+8], R0
  mov R0, 1
  mov [SP+9], R0
  mov R0, 0xBFC8F5C3
  mov [SP+10], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_arc
.user_label_1024:
.for_1022_continue:
  mov R0, [global_gEGI_i_s0]
  mov R1, [BP-94]
  iadd R0, R1
  mov [global_gEGI_i_s0], R0
  jmp .for_1022_start
.for_1022_end:
.user_label_1025:
.user_label_1026:
  jmp .user_label_1046
.user_label_1027:
.user_label_1028:
.user_label_1029:
  mov R0, 1
  mov [global_gVDI_i_s0], R0
  mov R0, 4
  mov [BP-95], R0
.for_1030_start:
  mov R0, [global_gVDI_i_s0]
  mov R1, [BP-95]
  ile R0, R1
  jf R0, .for_1030_end
.user_label_1031:
  mov R0, [global_gGORILLAX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAX_iA_s0
  mov [SP], R1
  mov R1, [global_gVDPLAYER_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-252], R0
  mov R0, [global_gGORILLAY_iA_s0]
  mov [BP-253], R0
  mov R1, global_gGORILLAY_iA_s0
  mov [SP], R1
  mov R1, [global_gVDPLAYER_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-253]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-253], R0
  mov R0, global_gGORL_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
.user_label_1032:
  mov R0, 14
  mov [BP-239], R0
  mov R0, 0
  mov [BP-238], R0
  mov R0, __literal_string_54
  mov [BP-237], R0
  lea R0, [BP-239]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_1033:
  mov R0, 0x3E4CCCCD
  mov [global_gRST_s_s0], R0
.do_1034_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_1035_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_1035_end:
  mov R0, 56
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_1034_continue:
.do_1034_end:
  jmp .user_label_173
.user_label_1036:
.user_label_1037:
  mov R0, [global_gGORILLAX_iA_s0]
  mov [BP-252], R0
  mov R1, global_gGORILLAX_iA_s0
  mov [SP], R1
  mov R1, [global_gVDPLAYER_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-252]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-252], R0
  mov R0, [global_gGORILLAY_iA_s0]
  mov [BP-253], R0
  mov R1, global_gGORILLAY_iA_s0
  mov [SP], R1
  mov R1, [global_gVDPLAYER_i_s0]
  mov [SP+1], R1
  call __function_bas_ix1
  mov R1, R0
  mov R0, [BP-253]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-253], R0
  mov R0, global_gGORR_iA_s0
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP-252]
  mov [SP], R0
  mov R0, [BP-253]
  mov [SP+1], R0
  call __function_bas_put
.user_label_1038:
  mov R0, 14
  mov [BP-242], R0
  mov R0, 0
  mov [BP-241], R0
  mov R0, __literal_string_54
  mov [BP-240], R0
  lea R0, [BP-242]
  mov R1, [R0+0]
  mov [SP+0], R1
  mov R1, [R0+1]
  mov [SP+1], R1
  mov R1, [R0+2]
  mov [SP+2], R1
  call __function_bas_play
.user_label_1039:
  mov R0, 0x3E4CCCCD
  mov [global_gRST_s_s0], R0
.do_1040_start:
  mov R0, [BP-66]
  ige R0, 64
  jf R0, .if_1041_end
  mov R0, 28
  mov [SP], R0
  call __function_bas_error
.if_1041_end:
  mov R0, 57
  lea R1, [BP-65]
  mov R2, [BP-66]
  mov R3, R2
  iadd R3, 1
  mov [BP-66], R3
  iadd R1, R2
  mov [R1], R0
.do_1040_continue:
.do_1040_end:
  jmp .user_label_173
.user_label_1042:
.user_label_1043:
.for_1030_continue:
  mov R0, [global_gVDI_i_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_gVDI_i_s0], R1
  jmp .for_1030_start
.for_1030_end:
.user_label_1044:
.user_label_1045:
  jmp .user_label_1046
  jmp .user_label_1105
.user_label_1046:
  mov R0, [BP-66]
  igt R0, 0
  jf R0, .cond_else_100
  lea R0, [BP-65]
  mov R1, [BP-66]
  isub R1, 1
  mov [BP-66], R1
  iadd R0, R1
  mov R0, [R0]
  jmp .cond_end_101
.cond_else_100:
  mov R0, 3
  mov [SP], R0
  call __function_bas_error
  mov R0, 0
.cond_end_101:
  isub R0, 1
  mov R1, R0
  ilt R1, 0
  jt R1, .switch_1047_end
  mov R1, R0
  igt R1, 56
  jt R1, .switch_1047_end
  mov R1, .jtab_102
  iadd R1, R0
  mov R1, [R1]
  jmp R1
.jtab_102:
  pointer .case_1048
  pointer .case_1049
  pointer .case_1050
  pointer .case_1051
  pointer .case_1052
  pointer .case_1053
  pointer .case_1054
  pointer .case_1055
  pointer .case_1056
  pointer .case_1057
  pointer .case_1058
  pointer .case_1059
  pointer .case_1060
  pointer .case_1061
  pointer .case_1062
  pointer .case_1063
  pointer .case_1064
  pointer .case_1065
  pointer .case_1066
  pointer .case_1067
  pointer .case_1068
  pointer .case_1069
  pointer .case_1070
  pointer .case_1071
  pointer .case_1072
  pointer .case_1073
  pointer .case_1074
  pointer .case_1075
  pointer .case_1076
  pointer .case_1077
  pointer .case_1078
  pointer .case_1079
  pointer .case_1080
  pointer .case_1081
  pointer .case_1082
  pointer .case_1083
  pointer .case_1084
  pointer .case_1085
  pointer .case_1086
  pointer .case_1087
  pointer .case_1088
  pointer .case_1089
  pointer .case_1090
  pointer .case_1091
  pointer .case_1092
  pointer .case_1093
  pointer .case_1094
  pointer .case_1095
  pointer .case_1096
  pointer .case_1097
  pointer .case_1098
  pointer .case_1099
  pointer .case_1100
  pointer .case_1101
  pointer .case_1102
  pointer .case_1103
  pointer .case_1104
.case_1048:
  jmp .user_label_77
.case_1049:
  jmp .user_label_81
.case_1050:
  jmp .user_label_85
.case_1051:
  jmp .user_label_89
.case_1052:
  jmp .user_label_93
.case_1053:
  jmp .user_label_121
.case_1054:
  jmp .user_label_127
.case_1055:
  jmp .user_label_133
.case_1056:
  jmp .user_label_139
.case_1057:
  jmp .user_label_195
.case_1058:
  jmp .user_label_200
.case_1059:
  jmp .user_label_204
.case_1060:
  jmp .user_label_208
.case_1061:
  jmp .user_label_212
.case_1062:
  jmp .user_label_216
.case_1063:
  jmp .user_label_220
.case_1064:
  jmp .user_label_224
.case_1065:
  jmp .user_label_229
.case_1066:
  jmp .user_label_321
.case_1067:
  jmp .user_label_326
.case_1068:
  jmp .user_label_331
.case_1069:
  jmp .user_label_336
.case_1070:
  jmp .user_label_344
.case_1071:
  jmp .user_label_348
.case_1072:
  jmp .user_label_352
.case_1073:
  jmp .user_label_358
.case_1074:
  jmp .user_label_365
.case_1075:
  jmp .user_label_372
.case_1076:
  jmp .user_label_379
.case_1077:
  jmp .user_label_386
.case_1078:
  jmp .user_label_395
.case_1079:
  jmp .user_label_402
.case_1080:
  jmp .user_label_668
.case_1081:
  jmp .user_label_672
.case_1082:
  jmp .user_label_676
.case_1083:
  jmp .user_label_690
.case_1084:
  jmp .user_label_700
.case_1085:
  jmp .user_label_709
.case_1086:
  jmp .user_label_718
.case_1087:
  jmp .user_label_727
.case_1088:
  jmp .user_label_731
.case_1089:
  jmp .user_label_737
.case_1090:
  jmp .user_label_741
.case_1091:
  jmp .user_label_760
.case_1092:
  jmp .user_label_767
.case_1093:
  jmp .user_label_785
.case_1094:
  jmp .user_label_796
.case_1095:
  jmp .user_label_859
.case_1096:
  jmp .user_label_894
.case_1097:
  jmp .user_label_901
.case_1098:
  jmp .user_label_929
.case_1099:
  jmp .user_label_947
.case_1100:
  jmp .user_label_961
.case_1101:
  jmp .user_label_967
.case_1102:
  jmp .user_label_988
.case_1103:
  jmp .user_label_1036
.case_1104:
  jmp .user_label_1042
.switch_1047_end:
  mov R0, 3
  mov [SP], R0
  call __function_bas_error
.user_label_1105:
  call __function_bas_end
  mov R0, 0
.return:
  mov SP, BP
  pop BP
  ret

__function_kb_probe_keys_s0:
  push BP
  mov BP, SP
  isub SP, 21
  call __function_get_frame_counter
  mov [BP-17], R0
  mov R0, [global_bas_kbd_port_s0]
  ilt R0, 0
  jf R0, .cond_else_103
  mov R0, 1
  jmp .cond_end_104
.cond_else_103:
  mov R0, [global_bas_kbd_port_s0]
.cond_end_104:
  mov [BP-18], R0
  mov R0, [global_bas_kbd_port_s0]
  ilt R0, 0
  jf R0, .cond_else_105
  mov R0, 3
  jmp .cond_end_106
.cond_else_105:
  mov R0, [global_bas_kbd_port_s0]
.cond_end_106:
  mov [BP-19], R0
  mov R0, [BP-17]
  mov R1, [global_kb_frame_s0]
  ieq R0, R1
  jf R0, .if_1375_end
  jmp .return
.if_1375_end:
  mov R0, [BP-17]
  mov [global_kb_frame_s0], R0
  mov R0, [global_bas_kbd_port_s0]
  ieq R0, 0
  jf R0, .if_1376_end
  jmp .return
.if_1376_end:
  mov R0, 0
  mov [global_kb_conn_s0], R0
  mov R0, [BP-18]
  mov [BP-15], R0
.for_1377_start:
  mov R0, [BP-15]
  mov R1, [BP-19]
  ile R0, R1
  jf R0, .for_1377_end
  mov R0, [BP-15]
  mov [SP], R0
  lea R0, [BP-11]
  mov [SP+1], R0
  call __function_bas_read_pad_s0
  mov [BP-16], R0
  mov R0, [BP-16]
  jt R0, .if_1378_end
  mov R0, 0
  mov R1, global_kb_seen_s0
  mov R2, [BP-15]
  iadd R1, R2
  mov [R1], R0
  mov R0, 0
  mov R1, global_kb_was_s0
  mov R2, [BP-15]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-15]
  mov R1, [global_kb_port_s0]
  ieq R0, R1
  jf R0, .if_1379_end
  mov R0, [global_bas_kbd_port_s0]
  ilt R0, 0
  jf R0, .if_1379_end
  mov R0, 0
  mov [global_kb_port_s0], R0
.if_1379_end:
  jmp .for_1377_continue
.if_1378_end:
  mov R0, 1
  mov [global_kb_conn_s0], R0
  mov R0, 0
  mov [BP-12], R0
  mov R0, 0
  mov [BP-13], R0
.for_1380_start:
  mov R0, [BP-13]
  ilt R0, 11
  jf R0, .for_1380_end
  mov R0, [BP-12]
  lea R1, [BP-11]
  mov R2, [BP-13]
  iadd R1, R2
  mov R1, [R1]
  mov R2, [BP-13]
  shl R1, R2
  or R0, R1
  mov [BP-12], R0
.for_1380_continue:
  mov R0, [BP-13]
  mov R1, R0
  iadd R1, 1
  mov [BP-13], R1
  jmp .for_1380_start
.for_1380_end:
  mov R0, [BP-12]
  and R0, 3
  mov [BP-14], R0
  mov R0, [BP-15]
  mov R1, [global_kb_port_s0]
  ine R0, R1
  jf R0, .if_1381_else
  mov R0, [global_bas_kbd_port_s0]
  igt R0, 0
  jt R0, .skip_107
  mov R0, [BP-14]
  ieq R0, 1
  jt R0, .skip_108
  mov R0, [BP-14]
  ieq R0, 2
  jf R0, .if_1381_else
.skip_108:
  mov R0, [BP-14]
  mov R1, global_kb_was_s0
  mov R2, [BP-15]
  iadd R1, R2
  mov R1, [R1]
  and R1, 3
  ine R0, R1
  jf R0, .if_1381_else
  mov R0, [BP-12]
  and R0, 12
  ieq R0, 4
  jt R0, .skip_109
  mov R0, [BP-12]
  and R0, 12
  ieq R0, 8
  jf R0, .if_1381_else
.skip_109:
  mov R0, [BP-12]
  mov R1, R0
  ilt R1, 0
  imul R1, -1
  xor R0, R1
  shl R0, -4
  xor R0, R1
  ine R0, 0
  jf R0, .if_1381_else
.skip_107:
  mov R0, [BP-15]
  mov [global_kb_port_s0], R0
  mov R0, 0
  mov [global_kb_page_s0], R0
  mov [global_kb_side_s0], R0
  jmp .if_1381_end
.if_1381_else:
  mov R0, [BP-15]
  mov R1, [global_kb_port_s0]
  ieq R0, R1
  jf R0, .if_1382_end
  mov R0, global_kb_seen_s0
  mov R1, [BP-15]
  iadd R0, R1
  mov R0, [R0]
  jt R0, .if_1382_end
  mov R0, 0
  mov [global_kb_page_s0], R0
  mov [global_kb_side_s0], R0
.if_1382_end:
.if_1381_end:
  mov R0, 1
  mov R1, global_kb_seen_s0
  mov R2, [BP-15]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-12]
  mov R1, global_kb_was_s0
  mov R2, [BP-15]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-15]
  mov R1, [global_kb_port_s0]
  ieq R0, R1
  jf R0, .if_1383_end
  mov R0, [BP-12]
  mov [SP], R0
  mov R0, [BP-17]
  mov [SP+1], R0
  call __function_kb_decode_s0
.if_1383_end:
.for_1377_continue:
  mov R0, [BP-15]
  mov R1, R0
  iadd R1, 1
  mov [BP-15], R1
  jmp .for_1377_start
.for_1377_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_pump_s0:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, 0
  mov [BP-2], R0
  mov R0, 0x00000000
  mov [BP-4], R0
  mov R0, [global_snd_active_s0]
  jt R0, .if_1610_end
  jmp .return
.if_1610_end:
  call __function_get_frame_counter
  mov [BP-1], R0
  mov R0, [BP-1]
  mov R1, [global_snd_last_s0]
  ieq R0, R1
  jf R0, .if_1611_end
  jmp .return
.if_1611_end:
  mov R0, [BP-1]
  mov [global_snd_last_s0], R0
  mov R0, [BP-1]
  mov R1, [global_snd_base_s0]
  isub R0, R1
  cif R0
  mov [BP-3], R0
.for_1612_start:
  mov R0, [global_snd_qcount_s0]
  igt R0, 0
  jf R0, .for_1612_end
  mov R0, [global_snd_head_at_s0]
  mov R1, [BP-3]
  fle R0, R1
  jf R0, .for_1612_end
  mov R0, global_snd_q_freq_s0
  mov R1, [global_snd_qhead_s0]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-4], R0
  mov R0, global_snd_q_on_s0
  mov R1, [global_snd_qhead_s0]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-5], R0
  mov R0, [global_snd_head_at_s0]
  mov R1, [BP-5]
  fadd R0, R1
  mov [global_snd_off_at_s0], R0
  mov R0, [global_snd_head_at_s0]
  mov R1, global_snd_q_len_s0
  mov R2, [global_snd_qhead_s0]
  iadd R1, R2
  mov R1, [R1]
  fadd R0, R1
  mov [global_snd_head_at_s0], R0
  mov R0, [global_snd_qhead_s0]
  iadd R0, 1
  imod R0, 512
  mov [global_snd_qhead_s0], R0
  mov R0, [global_snd_qcount_s0]
  mov R1, R0
  isub R1, 1
  mov [global_snd_qcount_s0], R1
  mov R0, 1
  mov [BP-2], R0
.for_1612_continue:
  jmp .for_1612_start
.for_1612_end:
  mov R0, [BP-2]
  jf R0, .if_1613_else
  mov R0, [BP-4]
  mov R1, 0x00000000
  fgt R0, R1
  jf R0, .if_1614_else
  mov R0, [global_snd_off_at_s0]
  mov R1, [BP-3]
  fgt R0, R1
  jf R0, .if_1614_else
  call __function_snd_setup_s0
  mov R0, 3
  mov [SP], R0
  call __function_select_channel
  mov R0, [BP-4]
  mov R1, 0x44AC4400
  fdiv R0, R1
  mov [SP], R0
  call __function_set_channel_speed
  mov R0, 3
  mov [SP], R0
  call __function_play_channel
  mov R0, 1
  mov [SP], R0
  call __function_set_channel_loop
  mov R0, 1
  mov [global_snd_sounding_s0], R0
  jmp .if_1614_end
.if_1614_else:
  call __function_snd_silence_s0
.if_1614_end:
  jmp .if_1613_end
.if_1613_else:
  mov R0, [global_snd_sounding_s0]
  jf R0, .if_1615_end
  mov R0, [BP-3]
  mov R1, [global_snd_off_at_s0]
  fge R0, R1
  jf R0, .if_1615_end
  call __function_snd_silence_s0
.if_1615_end:
.if_1613_end:
  mov R0, [global_snd_qcount_s0]
  ieq R0, 0
  jf R0, .if_1616_end
  mov R0, [BP-3]
  mov R1, [global_snd_tail_s0]
  fge R0, R1
  jf R0, .if_1616_end
  call __function_snd_silence_s0
  mov R0, 0
  mov [global_snd_active_s0], R0
.if_1616_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_end_frame_s0:
  push BP
  mov BP, SP
  call __function_snd_pump_s0
  call __function_end_frame
  call __function_kb_probe_keys_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_msg_end_s0:
  push BP
  mov BP, SP
  isub SP, 1
  call __function_bas_finish_files_s0
  mov R0, [global_bas_col_s0]
  igt R0, 0
  jf R0, .if_1688_end
  call __function_bas_newline_s0
.if_1688_end:
  mov R0, 49152
  mov [global_bas_attr_s0], R0
  mov R0, [BP+2]
  mov [SP], R0
  call __function_bas_puts_s0
  call __function_bas_newline_s0
  mov R0, 57344
  mov [global_bas_attr_s0], R0
  mov R0, __literal_string_17
  mov [SP], R0
  call __function_bas_puts_s0
  call __function_bas_wait_end_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_talloc_s0:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  ilt R0, 0
  jf R0, .if_1127_end
  mov R0, 0
  mov [BP+2], R0
.if_1127_end:
  mov R0, [global_bas_tmp_top]
  mov R1, [BP+2]
  iadd R0, R1
  igt R0, 16384
  jf R0, .if_1128_end
  mov R0, 14
  mov [SP], R0
  call __function_bas_error
.if_1128_end:
  mov R0, global_bas_tmp
  mov R1, [global_bas_tmp_top]
  iadd R0, R1
  mov [BP-1], R0
  mov R0, [global_bas_tmp_top]
  mov R1, [BP+2]
  iadd R0, R1
  mov [global_bas_tmp_top], R0
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_mk_s0:
  push BP
  mov BP, SP
  isub SP, 3
  mov R0, [BP+4]
  mov [BP-3], R0
  mov R0, 0
  mov [BP-2], R0
  mov R0, [BP+3]
  mov [BP-1], R0
  lea R0, [BP-3]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_isdig_s0:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  ige R0, 48
  jf R0, .and_end_110
  mov R0, [BP+2]
  ile R0, 57
.and_end_110:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_copy_s0:
  push BP
  mov BP, SP
  isub SP, 7
  mov R0, [BP+4]
  mov [SP], R0
  call __function_bas_talloc_s0
  mov [BP-1], R0
  mov R0, [BP-1]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+4]
  mov [SP+2], R0
  call __function_memcpy
  lea R0, [BP-4]
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  mov R0, [BP+4]
  mov [SP+2], R0
  call __function_bas_mk_s0
  lea R0, [BP-4]
  mov R1, [BP+2]
  mov R2, [R0]
  mov [R1], R2
  mov R2, [R0+1]
  mov [R1+1], R2
  mov R2, [R0+2]
  mov [R1+2], R2
  mov R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_inttext_s0:
  push BP
  mov BP, SP
  isub SP, 20
  mov R0, 0
  mov [BP-17], R0
  mov R0, 0
  mov [BP-18], R0
  mov R0, [BP+2]
  ilt R0, 0
  jf R0, .cond_else_111
  mov R0, 0
  mov R1, [BP+2]
  isub R0, R1
  jmp .cond_end_112
.cond_else_111:
  mov R0, [BP+2]
.cond_end_112:
  mov [BP-19], R0
.do_1183_start:
  mov R0, 48
  mov R1, [BP-19]
  mov R2, 10
  mov [BP-20], R0
  mov R0, R1
  mov R1, R2
  call __v32cc_udivmod
  mov R1, R1
  mov R0, [BP-20]
  iadd R0, R1
  lea R1, [BP-16]
  mov R2, [BP-17]
  mov R3, R2
  iadd R3, 1
  mov [BP-17], R3
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-19]
  mov R1, 10
  call __v32cc_udivmod
  mov [BP-19], R0
.do_1183_continue:
  mov R0, [BP-19]
  jt R0, .do_1183_start
.do_1183_end:
  mov R0, [BP+2]
  ilt R0, 0
  jf R0, .if_1184_end
  mov R0, 45
  mov R1, [BP+3]
  mov R2, [BP-18]
  mov R3, R2
  iadd R3, 1
  mov [BP-18], R3
  iadd R1, R2
  mov [R1], R0
.if_1184_end:
.for_1185_start:
  mov R0, [BP-17]
  jf R0, .for_1185_end
  lea R0, [BP-16]
  mov R1, [BP-17]
  isub R1, 1
  mov [BP-17], R1
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+3]
  mov R2, [BP-18]
  mov R3, R2
  iadd R3, 1
  mov [BP-18], R3
  iadd R1, R2
  mov [R1], R0
.for_1185_continue:
  jmp .for_1185_start
.for_1185_end:
  mov R0, 0
  mov R1, [BP+3]
  mov R2, [BP-18]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-18]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_scroll_s0:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, [global_bas_vtop_s0]
  imul R0, 80
  mov [BP-2], R0
  mov R0, [global_bas_vbot_s0]
  imul R0, 80
  mov [BP-3], R0
  mov R0, [BP-2]
  mov [BP-1], R0
.for_1228_start:
  mov R0, [BP-1]
  mov R1, [BP-3]
  ilt R0, R1
  jf R0, .for_1228_end
  mov R0, global_v32term_want
  mov R1, [BP-1]
  iadd R1, 80
  iadd R0, R1
  mov R0, [R0]
  mov R1, global_v32term_want
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1228_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1228_start
.for_1228_end:
  mov R0, [BP-3]
  mov [BP-1], R0
.for_1229_start:
  mov R0, [BP-1]
  mov R1, [BP-3]
  iadd R1, 80
  ilt R0, R1
  jf R0, .for_1229_end
  mov R0, 32
  mov R1, [global_bas_attr_s0]
  or R0, R1
  mov R1, global_v32term_want
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1229_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1229_start
.for_1229_end:
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP-3]
  iadd R0, 80
  isub R0, 1
  mov [SP+1], R0
  call __function_v32term_dirty_range
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_newline_s0:
  push BP
  mov BP, SP
  mov R0, 0
  mov [global_bas_col_s0], R0
  mov R0, [global_bas_row_s0]
  mov R1, [global_bas_vbot_s0]
  ieq R0, R1
  jf R0, .if_1230_else
  call __function_bas_scroll_s0
  jmp .if_1230_end
.if_1230_else:
  mov R0, [global_bas_row_s0]
  ilt R0, 23
  jf R0, .if_1231_end
  mov R0, [global_bas_row_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_bas_row_s0], R1
.if_1231_end:
.if_1230_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_putc_s0:
  push BP
  mov BP, SP
  isub SP, 3
  mov R0, [BP+2]
  and R0, 255
  mov [BP+2], R0
  mov R0, [BP+2]
  ieq R0, 10
  jt R0, .skip_113
  mov R0, [BP+2]
  ieq R0, 13
  jf R0, .if_1232_end
.skip_113:
  call __function_bas_newline_s0
  jmp .return
.if_1232_end:
  mov R0, [global_bas_col_s0]
  ige R0, 80
  jf R0, .if_1233_end
  call __function_bas_newline_s0
.if_1233_end:
  mov R0, [BP+2]
  ieq R0, 7
  jf R0, .if_1234_end
  jmp .return
.if_1234_end:
  mov R0, [BP+2]
  ilt R0, 32
  jf R0, .if_1235_end
  mov R0, [BP+2]
  ine R0, 17
  jf R0, .if_1235_end
  mov R0, [BP+2]
  ine R0, 18
  jf R0, .if_1235_end
  mov R0, [BP+2]
  ine R0, 19
  jf R0, .if_1235_end
  mov R0, [BP+2]
  ine R0, 20
  jf R0, .if_1235_end
  mov R0, 32
  mov [BP+2], R0
.if_1235_end:
  mov R0, [BP+2]
  igt R0, 127
  jf R0, .if_1236_end
  mov R0, 63
  mov [BP+2], R0
.if_1236_end:
  mov R0, [global_bas_row_s0]
  mov [SP], R0
  mov R0, [global_bas_col_s0]
  mov [SP+1], R0
  mov R0, [BP+2]
  mov R1, [global_bas_attr_s0]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, 1
  mov [global_bas_scr_text_s0], R0
  mov R0, [global_bas_col_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_bas_col_s0], R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_puts_s0:
  push BP
  mov BP, SP
  isub SP, 1
.for_1237_start:
  mov R0, [BP+2]
  mov R0, [R0]
  jf R0, .for_1237_end
  mov R0, [BP+2]
  mov R1, R0
  iadd R1, 1
  mov [BP+2], R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_putc_s0
.for_1237_continue:
  jmp .for_1237_start
.for_1237_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_g_cls_rows_s0:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, 0
  mov [BP-1], R0
  mov R0, [global_g_h_s0]
  isub R0, 1
  mov [BP-2], R0
  mov R0, [global_g_fb_s0]
  jt R0, .if_1522_end
  jmp .return
.if_1522_end:
  mov R0, 0
  mov [global_g_rn_s0], R0
  mov R0, [BP+2]
  ilt R0, 0
  jf R0, .if_1523_else
  call __function_g_forget_s0
  mov R0, [global_bas_bg_s0]
  mov [global_g_clean_s0], R0
  jmp .if_1523_end
.if_1523_else:
  mov R0, [BP+2]
  cif R0
  mov R1, [global_g_offy_s0]
  fsub R0, R1
  mov R1, [global_g_scale_s0]
  fdiv R0, R1
  cfi R0
  mov [BP-1], R0
  mov R0, [BP+3]
  cif R0
  mov R1, [global_g_offy_s0]
  fsub R0, R1
  mov R1, [global_g_scale_s0]
  fdiv R0, R1
  cfi R0
  mov [BP-2], R0
  mov R0, [BP-1]
  ilt R0, 0
  jf R0, .if_1524_end
  mov R0, 0
  mov [BP-1], R0
.if_1524_end:
  mov R0, [BP-2]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .if_1525_end
  mov R0, [global_g_h_s0]
  isub R0, 1
  mov [BP-2], R0
.if_1525_end:
.if_1523_end:
  mov R0, [BP-2]
  mov R1, [BP-1]
  ige R0, R1
  jf R0, .if_1526_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-1]
  mov R2, [global_g_w_s0]
  imul R1, R2
  iadd R0, R1
  mov [SP], R0
  mov R0, [global_bas_bg_s0]
  mov [SP+1], R0
  mov R0, [BP-2]
  mov R1, [BP-1]
  isub R0, R1
  iadd R0, 1
  mov R1, [global_g_w_s0]
  imul R0, R1
  mov [SP+2], R0
  call __function_memset
.if_1526_end:
  mov R0, [BP+2]
  ige R0, 0
  jf R0, .if_1527_end
  mov R0, [global_bas_bg_s0]
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  mov R0, [BP-2]
  mov [SP+2], R0
  call __function_g_note_s0
.if_1527_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_g_background_changed_s0:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [global_g_fb_s0]
  jt R0, .if_1540_end
  jmp .return
.if_1540_end:
  call __function_g_run_flush_s0
  mov R0, [global_g_clean_s0]
  mov R1, [global_bas_bg_s0]
  ine R0, R1
  jf R0, .if_1541_end
  mov R0, 0
  mov [BP-1], R0
.for_1542_start:
  mov R0, [BP-1]
  mov R1, [global_g_w_s0]
  mov R2, [global_g_h_s0]
  imul R1, R2
  ilt R0, R1
  jf R0, .for_1542_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov R1, [global_g_clean_s0]
  ieq R0, R1
  jf R0, .if_1543_end
  mov R0, [global_bas_bg_s0]
  mov R1, [global_g_fb_s0]
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.if_1543_end:
.for_1542_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1542_start
.for_1542_end:
  mov R0, [global_bas_bg_s0]
  mov [global_g_clean_s0], R0
  mov R0, [global_bas_bg_s0]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, [global_g_h_s0]
  isub R0, 1
  mov [SP+2], R0
  call __function_g_note_s0
.if_1541_end:
  call __function_g_repaint_all_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_g_rect_px_s0:
  push BP
  mov BP, SP
  isub SP, 2
  call __function_bas_gpu_room_s0
  mov R1, [BP+4]
  mov R2, [BP+5]
  imul R1, R2
  iadd R1, 100
  ilt R0, R1
  jf R0, .if_1491_end
  call __function_bas_end_frame_s0
.if_1491_end:
  mov R0, -1
  mov [SP], R0
  call __function_select_texture
  mov R0, 1200
  mov [SP], R0
  call __function_select_region
  mov R0, [BP+6]
  mov [SP], R0
  call __function_set_multiply_color
  mov R0, [BP+4]
  cif R0
  mov [SP], R0
  mov R0, [BP+5]
  cif R0
  mov [SP+1], R0
  call __function_set_drawing_scale
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  call __function_draw_region_zoomed_at
  mov R0, 0x3F800000
  mov [SP], R0
  mov R0, 0x3F800000
  mov [SP+1], R0
  call __function_set_drawing_scale
  mov R0, -1
  mov [SP], R0
  call __function_set_multiply_color
.return:
  mov SP, BP
  pop BP
  ret

__function_kb_push_s0:
  push BP
  mov BP, SP
  mov R0, [global_kb_qn_s0]
  ilt R0, 64
  jf R0, .if_1324_end
  mov R0, [BP+2]
  mov R1, global_kb_q_s0
  mov R2, [global_kb_qhead_s0]
  mov R3, [global_kb_qn_s0]
  iadd R2, R3
  imod R2, 64
  iadd R1, R2
  mov [R1], R0
  mov R0, [global_kb_qn_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_kb_qn_s0], R1
.if_1324_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_kb_pop_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [global_kb_qn_s0]
  ieq R0, 0
  jf R0, .if_1325_end
  mov R0, 0
  jmp .return
.if_1325_end:
  mov R0, global_kb_q_s0
  mov R1, [global_kb_qhead_s0]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-1], R0
  mov R0, [global_kb_qhead_s0]
  iadd R0, 1
  imod R0, 64
  mov [global_kb_qhead_s0], R0
  mov R0, [global_kb_qn_s0]
  mov R1, R0
  isub R1, 1
  mov [global_kb_qn_s0], R1
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_kb_symbol_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [%eval(global_kb_held_s0+6)]
  cib R0
  jt R0, .or_end_114
  mov R0, [%eval(global_kb_held_s0+7)]
  cib R0
.or_end_114:
  mov [BP-1], R0
  mov R0, [BP+2]
  ige R0, 97
  jf R0, .if_1326_end
  mov R0, [BP+2]
  ile R0, 122
  jf R0, .if_1326_end
  mov R0, [BP-1]
  mov R1, [global_kb_caps_s0]
  ine R0, R1
  jf R0, .cond_else_115
  mov R0, [BP+2]
  isub R0, 32
  jmp .cond_end_116
.cond_else_115:
  mov R0, [BP+2]
.cond_end_116:
  jmp .return
.if_1326_end:
  mov R0, [BP-1]
  jt R0, .if_1327_end
  mov R0, [BP+2]
  jmp .return
.if_1327_end:
  mov R0, [BP+2]
  isub R0, 39
  mov R1, R0
  ilt R1, 0
  jt R1, .switch_1328_end
  mov R1, R0
  igt R1, 57
  jt R1, .switch_1328_end
  mov R1, .jtab_117
  iadd R1, R0
  mov R1, [R1]
  jmp R1
.jtab_117:
  pointer .case_1345
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .case_1346
  pointer .case_1339
  pointer .case_1347
  pointer .case_1348
  pointer .case_1338
  pointer .case_1329
  pointer .case_1330
  pointer .case_1331
  pointer .case_1332
  pointer .case_1333
  pointer .case_1334
  pointer .case_1335
  pointer .case_1336
  pointer .case_1337
  pointer .switch_1328_end
  pointer .case_1344
  pointer .switch_1328_end
  pointer .case_1340
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .case_1341
  pointer .case_1343
  pointer .case_1342
  pointer .switch_1328_end
  pointer .switch_1328_end
  pointer .case_1349
.case_1329:
  mov R0, 33
  jmp .return
.case_1330:
  mov R0, 64
  jmp .return
.case_1331:
  mov R0, 35
  jmp .return
.case_1332:
  mov R0, 36
  jmp .return
.case_1333:
  mov R0, 37
  jmp .return
.case_1334:
  mov R0, 94
  jmp .return
.case_1335:
  mov R0, 38
  jmp .return
.case_1336:
  mov R0, 42
  jmp .return
.case_1337:
  mov R0, 40
  jmp .return
.case_1338:
  mov R0, 41
  jmp .return
.case_1339:
  mov R0, 95
  jmp .return
.case_1340:
  mov R0, 43
  jmp .return
.case_1341:
  mov R0, 123
  jmp .return
.case_1342:
  mov R0, 125
  jmp .return
.case_1343:
  mov R0, 124
  jmp .return
.case_1344:
  mov R0, 58
  jmp .return
.case_1345:
  mov R0, 34
  jmp .return
.case_1346:
  mov R0, 60
  jmp .return
.case_1347:
  mov R0, 62
  jmp .return
.case_1348:
  mov R0, 63
  jmp .return
.case_1349:
  mov R0, 126
  jmp .return
.switch_1328_end:
  mov R0, [BP+2]
.return:
  mov SP, BP
  pop BP
  ret

__function_kb_translate_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov R1, R0
  ieq R1, 1
  jt R1, .case_1351
  mov R1, R0
  ieq R1, 2
  jt R1, .case_1352
  mov R1, R0
  ieq R1, 3
  jt R1, .case_1353
  mov R1, R0
  ieq R1, 4
  jt R1, .case_1354
  mov R1, R0
  ieq R1, 8
  jt R1, .case_1355
  mov R1, R0
  ieq R1, 9
  jt R1, .case_1356
  mov R1, R0
  ieq R1, 13
  jt R1, .case_1357
  mov R1, R0
  ieq R1, 27
  jt R1, .case_1358
  mov R1, R0
  ieq R1, 127
  jt R1, .case_1359
  jmp .switch_1350_end
.case_1351:
  mov R0, 328
  jmp .return
.case_1352:
  mov R0, 336
  jmp .return
.case_1353:
  mov R0, 331
  jmp .return
.case_1354:
  mov R0, 333
  jmp .return
.case_1355:
  mov R0, 8
  jmp .return
.case_1356:
  mov R0, 9
  jmp .return
.case_1357:
  mov R0, 13
  jmp .return
.case_1358:
  mov R0, 27
  jmp .return
.case_1359:
  mov R0, 339
  jmp .return
.switch_1350_end:
  mov R0, [BP+2]
  ige R0, 14
  jf R0, .if_1360_end
  mov R0, [BP+2]
  ile R0, 23
  jf R0, .if_1360_end
  mov R0, 315
  mov R1, [BP+2]
  isub R1, 14
  iadd R0, R1
  jmp .return
.if_1360_end:
  mov R0, [BP+2]
  ieq R0, 24
  jt R0, .skip_118
  mov R0, [BP+2]
  ieq R0, 25
  jf R0, .if_1361_end
.skip_118:
  mov R0, 389
  mov R1, [BP+2]
  isub R1, 24
  iadd R0, R1
  jmp .return
.if_1361_end:
  mov R0, [BP+2]
  ige R0, 32
  jf R0, .if_1362_end
  mov R0, [BP+2]
  ilt R0, 127
  jf R0, .if_1362_end
  mov R0, [BP+2]
  mov [SP], R0
  call __function_kb_symbol_s0
  jmp .return
.if_1362_end:
  mov R0, 0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_read_pad_s0:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov [SP], R0
  call __function_select_gamepad
  call __function_gamepad_is_connected
  mov [BP-1], R0
  mov R0, [BP-1]
  jf R0, .if_1363_end
  call __function_gamepad_left
  igt R0, 0
  mov R1, [BP+3]
  mov [R1], R0
  call __function_gamepad_right
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+1], R0
  call __function_gamepad_up
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+2], R0
  call __function_gamepad_down
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+3], R0
  call __function_gamepad_button_start
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+4], R0
  call __function_gamepad_button_a
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+5], R0
  call __function_gamepad_button_b
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+6], R0
  call __function_gamepad_button_x
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+7], R0
  call __function_gamepad_button_y
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+8], R0
  call __function_gamepad_button_l
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+9], R0
  call __function_gamepad_button_r
  igt R0, 0
  mov R1, [BP+3]
  mov [R1+10], R0
.if_1363_end:
  mov R0, 0
  mov [SP], R0
  call __function_select_gamepad
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_kb_decode_s0:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, [BP+2]
  and R0, 3
  mov [BP-1], R0
  mov R0, [BP-1]
  ine R0, 0
  jf R0, .if_1364_end
  mov R0, [BP-1]
  mov R1, [global_kb_side_s0]
  ine R0, R1
  jf R0, .if_1364_end
  mov R0, [BP-1]
  mov [global_kb_side_s0], R0
  mov R0, [BP+2]
  mov R1, R0
  ilt R1, 0
  imul R1, -1
  xor R0, R1
  shl R0, -4
  xor R0, R1
  and R0, 127
  mov [BP-2], R0
  mov R0, [global_kb_page_s0]
  jf R0, .if_1365_end
  mov R0, [BP+3]
  mov R1, [global_kb_page_frame_s0]
  isub R0, R1
  ile R0, 30
  jf R0, .if_1366_end
  mov R0, [global_kb_page_s0]
  ieq R0, 30
  jf R0, .cond_else_119
  mov R0, [BP-2]
  iadd R0, 128
  jmp .cond_end_120
.cond_else_119:
  mov R0, [BP-2]
.cond_end_120:
  mov [BP-3], R0
  mov R0, [BP-3]
  igt R0, 0
  jf R0, .if_1367_end
  mov R0, [BP-3]
  igt R0, 127
  jf R0, .cond_else_121
  mov R0, 63
  jmp .cond_end_122
.cond_else_121:
  mov R0, [BP-3]
.cond_end_122:
  mov [SP], R0
  call __function_kb_push_s0
.if_1367_end:
  mov R0, -1
  mov [BP-2], R0
.if_1366_end:
  mov R0, 0
  mov [global_kb_page_s0], R0
.if_1365_end:
  mov R0, [BP-2]
  ieq R0, 30
  jt R0, .skip_123
  mov R0, [BP-2]
  ieq R0, 31
  jf R0, .if_1368_else
.skip_123:
  mov R0, [BP-2]
  mov [global_kb_page_s0], R0
  mov R0, [BP+3]
  mov [global_kb_page_frame_s0], R0
  jmp .if_1368_end
.if_1368_else:
  mov R0, [BP-2]
  igt R0, 0
  jf R0, .if_1369_end
  mov R0, [BP+2]
  and R0, 4
  ine R0, 0
  mov [BP-3], R0
  mov R0, [BP-3]
  mov R1, global_kb_held_s0
  mov R2, [BP-2]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-3]
  jf R0, .if_1370_end
  mov R0, [BP-2]
  ieq R0, 5
  jf R0, .if_1371_end
  mov R0, [global_kb_caps_s0]
  bnot R0
  mov [global_kb_caps_s0], R0
.if_1371_end:
  mov R0, [BP-2]
  mov [SP], R0
  call __function_kb_translate_s0
  mov [BP-4], R0
  mov R0, [BP-4]
  jf R0, .if_1372_end
  mov R0, [BP-4]
  mov [SP], R0
  call __function_kb_push_s0
.if_1372_end:
  mov R0, [BP-2]
  ige R0, 1
  jf R0, .if_1373_end
  mov R0, [BP-2]
  ile R0, 4
  jf R0, .if_1373_end
  mov R0, [BP-2]
  mov [global_rep_key_s0], R0
  mov R0, [BP+3]
  mov [global_rep_frame_s0], R0
.if_1373_end:
.if_1370_end:
.if_1369_end:
.if_1368_end:
.if_1364_end:
  mov R0, [global_rep_key_s0]
  jf R0, .if_1374_end
  mov R0, global_kb_held_s0
  mov R1, [global_rep_key_s0]
  iadd R0, R1
  mov R0, [R0]
  jf R0, .if_1374_end
  mov R0, [BP+3]
  mov R1, [global_rep_frame_s0]
  isub R0, R1
  igt R0, 20
  jf R0, .if_1374_end
  mov R0, [BP+3]
  mov R1, [global_rep_frame_s0]
  isub R0, R1
  and R0, 3
  ieq R0, 0
  jf R0, .if_1374_end
  mov R0, [global_kb_qn_s0]
  ieq R0, 0
  jf R0, .if_1374_end
  mov R0, [global_rep_key_s0]
  mov [SP], R0
  call __function_kb_translate_s0
  mov [BP-5], R0
  mov R0, [BP-5]
  mov [SP], R0
  call __function_kb_push_s0
.if_1374_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_kb_probe_s0:
  push BP
  mov BP, SP
  isub SP, 15
  call __function_get_frame_counter
  mov [BP-2], R0
  call __function_kb_probe_keys_s0
  mov R0, [BP-2]
  mov R1, [global_kb_pad_frame_s0]
  ieq R0, R1
  jf R0, .if_1384_end
  jmp .return
.if_1384_end:
  mov R0, [BP-2]
  mov [global_kb_pad_frame_s0], R0
  mov R0, [global_bas_kbd_port_s0]
  ine R0, 0
  jf R0, .if_1385_end
  mov R0, 0
  mov [BP-1], R0
.for_1386_start:
  mov R0, [BP-1]
  ilt R0, 11
  jf R0, .for_1386_end
  mov R0, 0
  lea R1, [BP-13]
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1386_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1386_start
.for_1386_end:
  mov R0, 0
  mov [SP], R0
  lea R0, [BP-13]
  mov [SP+1], R0
  call __function_bas_read_pad_s0
  jf R0, .if_1387_end
  mov R0, 0
  mov [BP-1], R0
.for_1388_start:
  mov R0, [BP-1]
  ilt R0, 11
  jf R0, .for_1388_end
  lea R0, [BP-13]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  jf R0, .if_1389_end
  mov R0, global_gp_prev_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  jt R0, .if_1389_end
  mov R0, __const_map_0_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  jf R0, .if_1389_end
  mov R0, __const_map_0_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_kb_push_s0
  mov R0, [BP-1]
  ilt R0, 4
  jf R0, .if_1390_end
  mov R0, 100
  mov R1, [BP-1]
  iadd R0, R1
  mov [global_rep_key_s0], R0
  mov R0, [BP-2]
  mov [global_rep_frame_s0], R0
.if_1390_end:
.if_1389_end:
  lea R0, [BP-13]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov R1, global_gp_prev_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1388_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1388_start
.for_1388_end:
  mov R0, [global_rep_key_s0]
  ige R0, 100
  jf R0, .if_1391_end
  lea R0, [BP-13]
  mov R1, [global_rep_key_s0]
  isub R1, 100
  iadd R0, R1
  mov R0, [R0]
  jf R0, .if_1391_end
  mov R0, [BP-2]
  mov R1, [global_rep_frame_s0]
  isub R0, R1
  igt R0, 20
  jf R0, .if_1391_end
  mov R0, [BP-2]
  mov R1, [global_rep_frame_s0]
  isub R0, R1
  and R0, 3
  ieq R0, 0
  jf R0, .if_1391_end
  mov R0, [global_kb_qn_s0]
  ieq R0, 0
  jf R0, .if_1391_end
  mov R0, __const_map_0_s0
  mov R1, [global_rep_key_s0]
  isub R1, 100
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_kb_push_s0
.if_1391_end:
.if_1387_end:
.if_1385_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_any_button_s0:
  push BP
  mov BP, SP
  isub SP, 14
  mov R0, 0
  mov [SP], R0
  lea R0, [BP-11]
  mov [SP+1], R0
  call __function_bas_read_pad_s0
  jf R0, .if_1414_end
  mov R0, 0
  mov [BP-12], R0
.for_1415_start:
  mov R0, [BP-12]
  ilt R0, 11
  jf R0, .for_1415_end
  lea R0, [BP-11]
  mov R1, [BP-12]
  iadd R0, R1
  mov R0, [R0]
  jf R0, .if_1416_end
  mov R0, 1
  jmp .return
.if_1416_end:
.for_1415_continue:
  mov R0, [BP-12]
  mov R1, R0
  iadd R1, 1
  mov [BP-12], R1
  jmp .for_1415_start
.for_1415_end:
.if_1414_end:
  mov R0, 0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_getkey_line_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 1
  mov [global_bas_scr_text_s0], R0
  call __function_kb_probe_s0
  mov R0, [global_bas_kbd_port_s0]
  ine R0, 0
  jf R0, .if_1417_end
  mov R0, [global_kb_conn_s0]
  jf R0, .if_1417_end
.for_1418_start:
  mov R0, [global_kb_port_s0]
  jt R0, .if_1419_end
  call __function_bas_any_button_s0
  jf R0, .if_1419_end
.for_1420_start:
  call __function_bas_any_button_s0
  jf R0, .for_1420_end
  call __function_bas_end_frame_s0
.for_1420_continue:
  jmp .for_1420_start
.for_1420_end:
  call __function_kb_probe_s0
  mov R0, 0
  mov [global_kb_qn_s0], R0
  jmp .for_1418_end
.if_1419_end:
  call __function_kb_pop_s0
  mov [BP-1], R0
  mov R0, [BP-1]
  jf R0, .if_1421_end
  mov R0, [BP-1]
  ige R0, 256
  jf R0, .cond_else_124
  mov R0, 0
  jmp .cond_end_125
.cond_else_124:
  mov R0, [BP-1]
.cond_end_125:
  jmp .return
.if_1421_end:
  call __function_v32term_flush
  call __function_bas_end_frame_s0
  call __function_kb_probe_s0
.for_1418_continue:
  jmp .for_1418_start
.for_1418_end:
.if_1417_end:
  call __function_v32osk_getkey
  mov [BP-1], R0
  mov R0, [BP-1]
  ieq R0, 10
  jf R0, .if_1422_end
  mov R0, 13
  mov [BP-1], R0
.if_1422_end:
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_readline_s0:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, 0
  mov [BP-1], R0
.for_1423_start:
  mov R0, [global_bas_col_s0]
  ilt R0, 80
  jf R0, .if_1424_end
  mov R0, [global_bas_row_s0]
  mov [SP], R0
  mov R0, [global_bas_col_s0]
  mov [SP+1], R0
  mov R0, 95
  mov R1, [global_bas_attr_s0]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
.if_1424_end:
  call __function_v32term_flush
  call __function_bas_getkey_line_s0
  mov [BP-2], R0
  mov R0, [global_bas_col_s0]
  ilt R0, 80
  jf R0, .if_1425_end
  mov R0, [global_bas_row_s0]
  mov [SP], R0
  mov R0, [global_bas_col_s0]
  mov [SP+1], R0
  mov R0, 32
  mov R1, [global_bas_attr_s0]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
.if_1425_end:
  mov R0, [BP-2]
  ieq R0, 13
  jt R0, .skip_126
  mov R0, [BP-2]
  ieq R0, 27
  jf R0, .if_1426_end
  mov R0, [BP-1]
  ieq R0, 0
  jf R0, .if_1426_end
.skip_126:
  jmp .for_1423_end
.if_1426_end:
  mov R0, [BP-2]
  ieq R0, 8
  jt R0, .skip_127
  mov R0, [BP-2]
  ieq R0, 127
  jf R0, .if_1427_end
.skip_127:
  mov R0, [BP-1]
  igt R0, 0
  jf R0, .if_1428_end
  mov R0, [BP-1]
  mov R1, R0
  isub R1, 1
  mov [BP-1], R1
  mov R0, [global_bas_col_s0]
  ieq R0, 0
  jf R0, .if_1429_end
  mov R0, [global_bas_row_s0]
  igt R0, 0
  jf R0, .if_1429_end
  mov R0, [global_bas_row_s0]
  mov R1, R0
  isub R1, 1
  mov [global_bas_row_s0], R1
  mov R0, 80
  mov [global_bas_col_s0], R0
.if_1429_end:
  mov R0, [global_bas_col_s0]
  mov R1, R0
  isub R1, 1
  mov [global_bas_col_s0], R1
  mov R0, [global_bas_row_s0]
  mov [SP], R0
  mov R0, [global_bas_col_s0]
  mov [SP+1], R0
  mov R0, 32
  mov R1, [global_bas_attr_s0]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
.if_1428_end:
  jmp .for_1423_continue
.if_1427_end:
  mov R0, [BP-2]
  ieq R0, 27
  jf R0, .if_1430_end
.for_1431_start:
  mov R0, [BP-1]
  igt R0, 0
  jf R0, .for_1431_end
  mov R0, [BP-1]
  mov R1, R0
  isub R1, 1
  mov [BP-1], R1
  mov R0, [global_bas_col_s0]
  mov R1, R0
  isub R1, 1
  mov [global_bas_col_s0], R1
  mov R0, [global_bas_row_s0]
  mov [SP], R0
  mov R0, [global_bas_col_s0]
  mov [SP+1], R0
  mov R0, 32
  mov R1, [global_bas_attr_s0]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
.for_1431_continue:
  jmp .for_1431_start
.for_1431_end:
  jmp .for_1423_continue
.if_1430_end:
  mov R0, [BP-2]
  ilt R0, 32
  jt R0, .skip_128
  mov R0, [BP-2]
  igt R0, 126
  jt R0, .skip_128
  mov R0, [BP-1]
  ige R0, 255
  jf R0, .if_1432_end
.skip_128:
  jmp .for_1423_continue
.if_1432_end:
  mov R0, [BP-2]
  mov R1, global_bas_line_buf_s0
  mov R2, [BP-1]
  mov R3, R2
  iadd R3, 1
  mov [BP-1], R3
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-2]
  mov [SP], R0
  call __function_bas_putc_s0
.for_1423_continue:
  jmp .for_1423_start
.for_1423_end:
  mov R0, [BP-1]
  mov [global_bas_line_len_s0], R0
  call __function_bas_newline_s0
  call __function_v32term_flush
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_split_s0:
  push BP
  mov BP, SP
  isub SP, 9
  mov R0, 0
  mov [BP-1], R0
  mov R0, [BP+2]
  mov [SP], R0
  call __function_strlen
  mov [BP-2], R0
  mov R0, 0
  mov [global_bas_nfld_s0], R0
.for_1433_start:
  mov R0, 0
  mov [BP-5], R0
.for_1434_start:
  mov R0, [BP-1]
  mov R1, [global_bas_line_len_s0]
  ilt R0, R1
  jf R0, .for_1434_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 32
  jf R0, .for_1434_end
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
.for_1434_continue:
  jmp .for_1434_start
.for_1434_end:
  mov R0, [BP-1]
  mov R1, [global_bas_line_len_s0]
  ilt R0, R1
  jf R0, .if_1435_else
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 34
  jf R0, .if_1435_else
  mov R0, [BP+2]
  mov R1, [global_bas_nfld_s0]
  mov R2, [BP-2]
  ilt R1, R2
  jf R1, .cond_else_129
  mov R1, [global_bas_nfld_s0]
  jmp .cond_end_130
.cond_else_129:
  mov R1, 0
.cond_end_130:
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 115
  jf R0, .if_1435_else
  mov R0, 1
  mov [BP-5], R0
  mov R0, [BP-1]
  iadd R0, 1
  mov [BP-1], R0
  mov [BP-3], R0
.for_1436_start:
  mov R0, [BP-1]
  mov R1, [global_bas_line_len_s0]
  ilt R0, R1
  jf R0, .for_1436_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ine R0, 34
  jf R0, .for_1436_end
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
.for_1436_continue:
  jmp .for_1436_start
.for_1436_end:
  mov R0, [BP-1]
  mov R1, [BP-3]
  isub R0, R1
  mov [BP-4], R0
  mov R0, [BP-1]
  mov R1, [global_bas_line_len_s0]
  ilt R0, R1
  jf R0, .if_1437_end
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
.if_1437_end:
.for_1438_start:
  mov R0, [BP-1]
  mov R1, [global_bas_line_len_s0]
  ilt R0, R1
  jf R0, .for_1438_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 32
  jf R0, .for_1438_end
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
.for_1438_continue:
  jmp .for_1438_start
.for_1438_end:
  mov R0, [BP-1]
  mov R1, [global_bas_line_len_s0]
  ilt R0, R1
  jf R0, .if_1439_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ine R0, 44
  jf R0, .if_1439_end
  mov R0, 0
  jmp .return
.if_1439_end:
  jmp .if_1435_end
.if_1435_else:
  mov R0, [BP-1]
  mov [BP-3], R0
.for_1440_start:
  mov R0, [BP-1]
  mov R1, [global_bas_line_len_s0]
  ilt R0, R1
  jf R0, .for_1440_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  ine R0, 44
  jf R0, .for_1440_end
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
.for_1440_continue:
  jmp .for_1440_start
.for_1440_end:
  mov R0, [BP-1]
  mov R1, [BP-3]
  isub R0, R1
  mov [BP-4], R0
.for_1441_start:
  mov R0, [BP-4]
  igt R0, 0
  jf R0, .for_1441_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-3]
  mov R2, [BP-4]
  iadd R1, R2
  isub R1, 1
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 32
  jf R0, .for_1441_end
  mov R0, [BP-4]
  mov R1, R0
  isub R1, 1
  mov [BP-4], R1
.for_1441_continue:
  jmp .for_1441_start
.for_1441_end:
.if_1435_end:
  mov R0, [global_bas_nfld_s0]
  ige R0, 64
  jt R0, .skip_131
  mov R0, [global_bas_nfld_s0]
  mov R1, [BP-2]
  ige R0, R1
  jf R0, .if_1442_end
.skip_131:
  mov R0, 0
  jmp .return
.if_1442_end:
  mov R0, [BP-3]
  mov R1, global_bas_fld_start_s0
  mov R2, [global_bas_nfld_s0]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP-4]
  mov R1, global_bas_fld_len_s0
  mov R2, [global_bas_nfld_s0]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP+2]
  mov R1, [global_bas_nfld_s0]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 110
  jf R0, .if_1443_else
  mov R0, [BP-5]
  jt R0, .if_1443_else
  mov R0, [BP-3]
  mov [BP-6], R0
  mov R0, [BP-3]
  mov R1, [BP-4]
  iadd R0, R1
  mov [BP-7], R0
  mov R0, 0
  mov [BP-8], R0
  mov R0, [BP-6]
  mov R1, [BP-7]
  ilt R0, R1
  jf R0, .if_1444_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 45
  jt R0, .skip_132
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 43
  jf R0, .if_1444_end
.skip_132:
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
.if_1444_end:
  mov R0, [BP-6]
  iadd R0, 1
  mov R1, [BP-7]
  ilt R0, R1
  jf R0, .if_1445_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 38
  jf R0, .if_1445_end
  mov R0, [BP-7]
  mov [BP-6], R0
  mov R0, 1
  mov [BP-8], R0
.if_1445_end:
.for_1446_start:
  mov R0, [BP-6]
  mov R1, [BP-7]
  ilt R0, R1
  jf R0, .for_1446_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .for_1446_end
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
  mov R0, 1
  mov [BP-8], R0
.for_1446_continue:
  jmp .for_1446_start
.for_1446_end:
  mov R0, [BP-6]
  mov R1, [BP-7]
  ilt R0, R1
  jf R0, .if_1447_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 46
  jf R0, .if_1447_end
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
.for_1448_start:
  mov R0, [BP-6]
  mov R1, [BP-7]
  ilt R0, R1
  jf R0, .for_1448_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .for_1448_end
  mov R0, 1
  mov [BP-8], R0
.for_1448_continue:
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
  jmp .for_1448_start
.for_1448_end:
.if_1447_end:
  mov R0, [BP-8]
  jf R0, .if_1449_end
  mov R0, [BP-6]
  mov R1, [BP-7]
  ilt R0, R1
  jf R0, .if_1449_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 69
  jt R0, .skip_133
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 101
  jt R0, .skip_133
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 68
  jt R0, .skip_133
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 100
  jf R0, .if_1449_end
.skip_133:
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
  mov R0, [BP-6]
  mov R1, [BP-7]
  ilt R0, R1
  jf R0, .if_1450_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 45
  jt R0, .skip_134
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 43
  jf R0, .if_1450_end
.skip_134:
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
.if_1450_end:
.for_1451_start:
  mov R0, [BP-6]
  mov R1, [BP-7]
  ilt R0, R1
  jf R0, .for_1451_end
  mov R0, global_bas_line_buf_s0
  mov R1, [BP-6]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .for_1451_end
  mov R0, [BP-6]
  mov R1, R0
  iadd R1, 1
  mov [BP-6], R1
.for_1451_continue:
  jmp .for_1451_start
.for_1451_end:
.if_1449_end:
  mov R0, [BP-6]
  mov R1, [BP-7]
  ine R0, R1
  jt R0, .skip_135
  mov R0, [BP-4]
  igt R0, 0
  jf R0, .if_1452_end
  mov R0, [BP-8]
  jt R0, .if_1452_end
.skip_135:
  mov R0, 0
  jmp .return
.if_1452_end:
  jmp .if_1443_end
.if_1443_else:
  mov R0, [BP+2]
  mov R1, [global_bas_nfld_s0]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 110
  jf R0, .if_1453_end
  mov R0, 0
  jmp .return
.if_1453_end:
.if_1443_end:
  mov R0, [global_bas_nfld_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_bas_nfld_s0], R1
  mov R0, [BP-1]
  mov R1, [global_bas_line_len_s0]
  ige R0, R1
  jf R0, .if_1454_end
  jmp .for_1433_end
.if_1454_end:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
.for_1433_continue:
  jmp .for_1433_start
.for_1433_end:
  mov R0, [global_bas_nfld_s0]
  mov R1, [BP-2]
  ieq R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_any_key_s0:
  push BP
  mov BP, SP
  call __function_kb_probe_s0
  call __function_kb_pop_s0
  ine R0, 0
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_gpu_room_s0:
  push BP
  mov BP, SP
  in R0, GPU_RemainingPixels
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_region_min_x_s0:
  push BP
  mov BP, SP
  in R0, GPU_RegionMinX
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_region_min_y_s0:
  push BP
  mov BP, SP
  in R0, GPU_RegionMinY
.return:
  mov SP, BP
  pop BP
  ret

__function_g_screen_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [global_g_fb_s0]
  jt R0, .if_1546_end
  mov R0, 307200
  mov [SP], R0
  call __function_malloc
  mov [global_g_fb_s0], R0
  mov R0, [global_g_fb_s0]
  jt R0, .if_1547_end
  mov R0, 7
  mov [SP], R0
  call __function_bas_error
.if_1547_end:
.if_1546_end:
  mov R0, [BP+2]
  mov [global_g_w_s0], R0
  mov R0, [BP+3]
  mov [global_g_h_s0], R0
  mov R0, 0
  mov [global_g_rn_s0], R0
  call __function_g_palette_reset_s0
  mov R0, 1
  mov [global_bas_scr_text_s0], R0
  mov R0, 0
  mov [SP], R0
  call __function_bas_cls
.return:
  mov SP, BP
  pop BP
  ret

__function_g_forget_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 0
  mov [BP-1], R0
.for_1495_start:
  mov R0, [BP-1]
  ile R0, 256
  jf R0, .for_1495_end
  mov R0, 32767
  mov R1, global_g_ymin_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
  mov R0, -1
  mov R1, global_g_ymax_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1495_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1495_start
.for_1495_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_g_note_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  ige R0, 0
  jf R0, .cond_else_136
  mov R0, [BP+2]
  ilt R0, 256
  jf R0, .cond_else_136
  mov R0, [BP+2]
  jmp .cond_end_137
.cond_else_136:
  mov R0, 256
.cond_end_137:
  mov [BP-1], R0
  mov R0, [BP+3]
  mov R1, global_g_ymin_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov R1, [R1]
  ilt R0, R1
  jf R0, .if_1496_end
  mov R0, [BP+3]
  mov R1, global_g_ymin_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.if_1496_end:
  mov R0, [BP+4]
  mov R1, global_g_ymax_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov R1, [R1]
  igt R0, R1
  jf R0, .if_1497_end
  mov R0, [BP+4]
  mov R1, global_g_ymax_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.if_1497_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_g_show_s0:
  push BP
  mov BP, SP
  isub SP, 10
  mov R0, [global_g_offx_s0]
  mov R1, [BP+2]
  cif R1
  mov R2, [global_g_scale_s0]
  fmul R1, R2
  fadd R0, R1
  cfi R0
  mov [BP-1], R0
  mov R0, [global_g_offy_s0]
  mov R1, [BP+3]
  cif R1
  mov R2, [global_g_scale_s0]
  fmul R1, R2
  fadd R0, R1
  cfi R0
  mov [BP-2], R0
  mov R0, [global_g_offx_s0]
  mov R1, [BP+2]
  mov R2, [BP+4]
  iadd R1, R2
  cif R1
  mov R2, [global_g_scale_s0]
  fmul R1, R2
  fadd R0, R1
  cfi R0
  mov R1, [BP-1]
  isub R0, R1
  mov [BP-3], R0
  mov R0, [global_g_offy_s0]
  mov R1, [BP+3]
  mov R2, [BP+5]
  iadd R1, R2
  cif R1
  mov R2, [global_g_scale_s0]
  fmul R1, R2
  fadd R0, R1
  cfi R0
  mov R1, [BP-2]
  isub R0, R1
  mov [BP-4], R0
  mov R0, [BP-3]
  ilt R0, 1
  jf R0, .if_1498_end
  mov R0, 1
  mov [BP-3], R0
.if_1498_end:
  mov R0, [BP-4]
  ilt R0, 1
  jf R0, .if_1499_end
  mov R0, 1
  mov [BP-4], R0
.if_1499_end:
  mov R0, [BP+6]
  mov [SP], R0
  call __function_bas_gcolor
  mov [BP-5], R0
  mov R0, [BP-1]
  mov [SP], R0
  mov R0, [BP-2]
  mov [SP+1], R0
  mov R0, [BP-3]
  mov [SP+2], R0
  mov R0, [BP-4]
  mov [SP+3], R0
  mov R0, [BP-5]
  mov [SP+4], R0
  call __function_g_rect_px_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_g_run_flush_s0:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, [global_g_rn_s0]
  jf R0, .if_1500_end
  mov R0, [global_g_rx0_s0]
  mov [SP], R0
  mov R0, [global_g_ry0_s0]
  mov [SP+1], R0
  mov R0, [global_g_rx1_s0]
  mov R1, [global_g_rx0_s0]
  isub R0, R1
  iadd R0, 1
  mov [SP+2], R0
  mov R0, [global_g_ry1_s0]
  mov R1, [global_g_ry0_s0]
  isub R0, R1
  iadd R0, 1
  mov [SP+3], R0
  mov R0, [global_g_ra_s0]
  mov [SP+4], R0
  call __function_g_show_s0
  mov R0, 0
  mov [global_g_rn_s0], R0
.if_1500_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_g_plot_s0:
  push BP
  mov BP, SP
  isub SP, 3
  mov R0, [BP+2]
  ilt R0, 0
  jt R0, .skip_138
  mov R0, [BP+3]
  ilt R0, 0
  jt R0, .skip_138
  mov R0, [BP+2]
  mov R1, [global_g_w_s0]
  ige R0, R1
  jt R0, .skip_138
  mov R0, [BP+3]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .if_1501_end
.skip_138:
  call __function_g_run_flush_s0
  jmp .return
.if_1501_end:
  mov R0, [BP+4]
  mov R1, [global_g_fb_s0]
  mov R2, [BP+3]
  mov R3, [global_g_w_s0]
  imul R2, R3
  mov R3, [BP+2]
  iadd R2, R3
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP+4]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+3]
  mov [SP+2], R0
  call __function_g_note_s0
  mov R0, [global_g_rn_s0]
  jf R0, .if_1502_end
  mov R0, [global_g_ra_s0]
  mov R1, [BP+4]
  ieq R0, R1
  jf R0, .if_1502_end
  mov R0, [BP+2]
  mov R1, [global_g_rx0_s0]
  ige R0, R1
  jf R0, .if_1503_end
  mov R0, [BP+2]
  mov R1, [global_g_rx1_s0]
  ile R0, R1
  jf R0, .if_1503_end
  mov R0, [BP+3]
  mov R1, [global_g_ry0_s0]
  ige R0, R1
  jf R0, .if_1503_end
  mov R0, [BP+3]
  mov R1, [global_g_ry1_s0]
  ile R0, R1
  jf R0, .if_1503_end
  jmp .return
.if_1503_end:
  mov R0, [global_g_rdir_s0]
  ine R0, 2
  jf R0, .if_1504_end
  mov R0, [BP+3]
  mov R1, [global_g_ry0_s0]
  ieq R0, R1
  jf R0, .if_1504_end
  mov R0, [BP+2]
  mov R1, [global_g_rx1_s0]
  iadd R1, 1
  ieq R0, R1
  jt R0, .skip_139
  mov R0, [BP+2]
  mov R1, [global_g_rx0_s0]
  isub R1, 1
  ieq R0, R1
  jf R0, .if_1504_end
.skip_139:
  mov R0, [BP+2]
  mov R1, [global_g_rx1_s0]
  igt R0, R1
  jf R0, .if_1505_else
  mov R0, [BP+2]
  mov [global_g_rx1_s0], R0
  jmp .if_1505_end
.if_1505_else:
  mov R0, [BP+2]
  mov [global_g_rx0_s0], R0
.if_1505_end:
  mov R0, 1
  mov [global_g_rdir_s0], R0
  jmp .return
.if_1504_end:
  mov R0, [global_g_rdir_s0]
  ine R0, 1
  jf R0, .if_1506_end
  mov R0, [BP+2]
  mov R1, [global_g_rx0_s0]
  ieq R0, R1
  jf R0, .if_1506_end
  mov R0, [BP+3]
  mov R1, [global_g_ry1_s0]
  iadd R1, 1
  ieq R0, R1
  jt R0, .skip_140
  mov R0, [BP+3]
  mov R1, [global_g_ry0_s0]
  isub R1, 1
  ieq R0, R1
  jf R0, .if_1506_end
.skip_140:
  mov R0, [BP+3]
  mov R1, [global_g_ry1_s0]
  igt R0, R1
  jf R0, .if_1507_else
  mov R0, [BP+3]
  mov [global_g_ry1_s0], R0
  jmp .if_1507_end
.if_1507_else:
  mov R0, [BP+3]
  mov [global_g_ry0_s0], R0
.if_1507_end:
  mov R0, 2
  mov [global_g_rdir_s0], R0
  jmp .return
.if_1506_end:
.if_1502_end:
  call __function_g_run_flush_s0
  mov R0, [BP+2]
  mov [global_g_rx1_s0], R0
  mov [global_g_rx0_s0], R0
  mov R0, [BP+3]
  mov [global_g_ry1_s0], R0
  mov [global_g_ry0_s0], R0
  mov R0, [BP+4]
  mov [global_g_ra_s0], R0
  mov R0, 0
  mov [global_g_rdir_s0], R0
  mov R0, 1
  mov [global_g_rn_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_g_fill_s0:
  push BP
  mov BP, SP
  isub SP, 7
  mov R0, [BP+2]
  mov R1, [BP+4]
  igt R0, R1
  jf R0, .if_1508_end
  mov R0, [BP+2]
  mov [BP-1], R0
  mov R0, [BP+4]
  mov [BP+2], R0
  mov R0, [BP-1]
  mov [BP+4], R0
.if_1508_end:
  mov R0, [BP+3]
  mov R1, [BP+5]
  igt R0, R1
  jf R0, .if_1509_end
  mov R0, [BP+3]
  mov [BP-1], R0
  mov R0, [BP+5]
  mov [BP+3], R0
  mov R0, [BP-1]
  mov [BP+5], R0
.if_1509_end:
  mov R0, [BP+4]
  ilt R0, 0
  jt R0, .skip_141
  mov R0, [BP+5]
  ilt R0, 0
  jt R0, .skip_141
  mov R0, [BP+2]
  mov R1, [global_g_w_s0]
  ige R0, R1
  jt R0, .skip_141
  mov R0, [BP+3]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .if_1510_end
.skip_141:
  jmp .return
.if_1510_end:
  mov R0, [BP+2]
  ilt R0, 0
  jf R0, .if_1511_end
  mov R0, 0
  mov [BP+2], R0
.if_1511_end:
  mov R0, [BP+3]
  ilt R0, 0
  jf R0, .if_1512_end
  mov R0, 0
  mov [BP+3], R0
.if_1512_end:
  mov R0, [BP+4]
  mov R1, [global_g_w_s0]
  ige R0, R1
  jf R0, .if_1513_end
  mov R0, [global_g_w_s0]
  isub R0, 1
  mov [BP+4], R0
.if_1513_end:
  mov R0, [BP+5]
  mov R1, [global_g_h_s0]
  ige R0, R1
  jf R0, .if_1514_end
  mov R0, [global_g_h_s0]
  isub R0, 1
  mov [BP+5], R0
.if_1514_end:
  call __function_g_run_flush_s0
  mov R0, [BP+3]
  mov [BP-2], R0
.for_1515_start:
  mov R0, [BP-2]
  mov R1, [BP+5]
  ile R0, R1
  jf R0, .for_1515_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-2]
  mov R2, [global_g_w_s0]
  imul R1, R2
  iadd R0, R1
  mov R1, [BP+2]
  iadd R0, R1
  mov [SP], R0
  mov R0, [BP+6]
  mov [SP+1], R0
  mov R0, [BP+4]
  mov R1, [BP+2]
  isub R0, R1
  iadd R0, 1
  mov [SP+2], R0
  call __function_memset
.for_1515_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1515_start
.for_1515_end:
  mov R0, [BP+6]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+5]
  mov [SP+2], R0
  call __function_g_note_s0
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+4]
  mov R1, [BP+2]
  isub R0, R1
  iadd R0, 1
  mov [SP+2], R0
  mov R0, [BP+5]
  mov R1, [BP+3]
  isub R0, R1
  iadd R0, 1
  mov [SP+3], R0
  mov R0, [BP+6]
  mov [SP+4], R0
  call __function_g_show_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_g_bres_s0:
  push BP
  mov BP, SP
  isub SP, 9
  mov R0, [BP+4]
  mov R1, [BP+2]
  isub R0, R1
  mov [BP-1], R0
  mov R0, [BP+5]
  mov R1, [BP+3]
  isub R0, R1
  mov [BP-2], R0
  mov R0, [BP-1]
  ilt R0, 0
  jf R0, .if_1516_end
  mov R0, [BP-1]
  imul R0, -1
  mov [BP-1], R0
.if_1516_end:
  mov R0, [BP-2]
  ilt R0, 0
  jf R0, .if_1517_end
  mov R0, [BP-2]
  imul R0, -1
  mov [BP-2], R0
.if_1517_end:
  mov R0, [BP+2]
  mov R1, [BP+4]
  ilt R0, R1
  jf R0, .cond_else_142
  mov R0, 1
  jmp .cond_end_143
.cond_else_142:
  mov R0, -1
.cond_end_143:
  mov [BP-3], R0
  mov R0, [BP+3]
  mov R1, [BP+5]
  ilt R0, R1
  jf R0, .cond_else_144
  mov R0, 1
  jmp .cond_end_145
.cond_else_144:
  mov R0, -1
.cond_end_145:
  mov [BP-4], R0
  mov R0, [BP-1]
  mov R1, [BP-2]
  isub R0, R1
  mov [BP-5], R0
.for_1518_start:
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+6]
  mov [SP+2], R0
  call __function_g_plot_s0
  mov R0, [BP+2]
  mov R1, [BP+4]
  ieq R0, R1
  jf R0, .if_1519_end
  mov R0, [BP+3]
  mov R1, [BP+5]
  ieq R0, R1
  jf R0, .if_1519_end
  jmp .for_1518_end
.if_1519_end:
  mov R0, 2
  mov R1, [BP-5]
  imul R0, R1
  mov [BP-6], R0
  mov R0, [BP-6]
  mov R1, [BP-2]
  imul R1, -1
  igt R0, R1
  jf R0, .if_1520_end
  mov R0, [BP-5]
  mov R1, [BP-2]
  isub R0, R1
  mov [BP-5], R0
  mov R0, [BP+2]
  mov R1, [BP-3]
  iadd R0, R1
  mov [BP+2], R0
.if_1520_end:
  mov R0, [BP-6]
  mov R1, [BP-1]
  ilt R0, R1
  jf R0, .if_1521_end
  mov R0, [BP-5]
  mov R1, [BP-1]
  iadd R0, R1
  mov [BP-5], R0
  mov R0, [BP+3]
  mov R1, [BP-4]
  iadd R0, R1
  mov [BP+3], R0
.if_1521_end:
.for_1518_continue:
  jmp .for_1518_start
.for_1518_end:
  call __function_g_run_flush_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_g_repaint_s0:
  push BP
  mov BP, SP
  isub SP, 9
  mov R0, global_g_ymin_s0
  mov R1, [BP+2]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-2], R0
.for_1528_start:
  mov R0, [BP-2]
  mov R1, global_g_ymax_s0
  mov R2, [BP+2]
  iadd R1, R2
  mov R1, [R1]
  ile R0, R1
  jf R0, .for_1528_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-2]
  mov R2, [global_g_w_s0]
  imul R1, R2
  iadd R0, R1
  mov [BP-4], R0
  mov R0, -1
  mov [BP-3], R0
  mov R0, 0
  mov [BP-1], R0
.for_1529_start:
  mov R0, [BP-1]
  mov R1, [global_g_w_s0]
  ile R0, R1
  jf R0, .for_1529_end
  mov R0, [BP-1]
  mov R1, [global_g_w_s0]
  ilt R0, R1
  jf R0, .if_1530_else
  mov R0, [BP-4]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+2]
  ieq R0, R1
  jf R0, .if_1530_else
  mov R0, [BP-3]
  ilt R0, 0
  jf R0, .if_1531_end
  mov R0, [BP-1]
  mov [BP-3], R0
.if_1531_end:
  jmp .if_1530_end
.if_1530_else:
  mov R0, [BP-3]
  ige R0, 0
  jf R0, .if_1532_end
  mov R0, [BP-3]
  mov [SP], R0
  mov R0, [BP-2]
  mov [SP+1], R0
  mov R0, [BP-1]
  mov R1, [BP-3]
  isub R0, R1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP+2]
  mov [SP+4], R0
  call __function_g_show_s0
  mov R0, -1
  mov [BP-3], R0
.if_1532_end:
.if_1530_end:
.for_1529_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1529_start
.for_1529_end:
.for_1528_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1528_start
.for_1528_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_g_text_again_s0:
  push BP
  mov BP, SP
  isub SP, 3
  mov R0, 0
  mov [BP-1], R0
.for_1533_start:
  mov R0, [BP-1]
  ilt R0, 1920
  jf R0, .for_1533_end
  mov R0, global_v32term_want
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  and R0, 255
  ine R0, 32
  jf R0, .if_1534_end
  mov R0, -1
  mov R1, global_v32term_shown
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.if_1534_end:
.for_1533_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1533_start
.for_1533_end:
  mov R0, 0
  mov [SP], R0
  mov R0, 1919
  mov [SP+1], R0
  call __function_v32term_dirty_range
  call __function_v32term_flush
.return:
  mov SP, BP
  pop BP
  ret

__function_g_repaint_all_s0:
  push BP
  mov BP, SP
  isub SP, 9
  call __function_g_run_flush_s0
  mov R0, [global_v32term_paper]
  mov [SP], R0
  call __function_clear_screen
  mov R0, 0
  mov [BP-1], R0
.for_1535_start:
  mov R0, [BP-1]
  ilt R0, 256
  jf R0, .for_1535_end
  mov R0, [BP-1]
  mov R1, [global_g_clean_s0]
  ine R0, R1
  jf R0, .if_1536_end
  mov R0, [BP-1]
  mov [SP], R0
  call __function_g_repaint_s0
.if_1536_end:
.for_1535_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1535_start
.for_1535_end:
  mov R0, [%eval(global_g_ymin_s0+256)]
  mov [BP-3], R0
.for_1537_start:
  mov R0, [BP-3]
  mov R1, [%eval(global_g_ymax_s0+256)]
  ile R0, R1
  jf R0, .for_1537_end
  mov R0, 0
  mov [BP-2], R0
.for_1538_start:
  mov R0, [BP-2]
  mov R1, [global_g_w_s0]
  ilt R0, R1
  jf R0, .for_1538_end
  mov R0, [global_g_fb_s0]
  mov R1, [BP-3]
  mov R2, [global_g_w_s0]
  imul R1, R2
  mov R2, [BP-2]
  iadd R1, R2
  iadd R0, R1
  mov R0, [R0]
  mov [BP-4], R0
  mov R0, [BP-4]
  ilt R0, 0
  jt R0, .skip_146
  mov R0, [BP-4]
  igt R0, 255
  jf R0, .if_1539_end
.skip_146:
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP-3]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 1
  mov [SP+3], R0
  mov R0, [BP-4]
  mov [SP+4], R0
  call __function_g_show_s0
.if_1539_end:
.for_1538_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1538_start
.for_1538_end:
.for_1537_continue:
  mov R0, [BP-3]
  mov R1, R0
  iadd R1, 1
  mov [BP-3], R1
  jmp .for_1537_start
.for_1537_end:
  call __function_g_text_again_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_g_palette_reset_s0:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, 0
  mov [BP-1], R0
.for_1544_start:
  mov R0, [BP-1]
  ilt R0, 256
  jf R0, .for_1544_end
  mov R0, 0
  mov R1, global_g_palset_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1544_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1544_start
.for_1544_end:
  mov R0, 0
  mov [BP-1], R0
.for_1545_start:
  mov R0, [BP-1]
  ilt R0, 16
  jf R0, .for_1545_end
  mov R0, __const_bas_cga_s0
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov R1, global_v32term_palette
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_1545_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_1545_start
.for_1545_end:
  mov R0, [global_bas_bg_s0]
  mov [SP], R0
  call __function_bas_gcolor
  mov [global_v32term_paper], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_g_round_s0:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  mov R1, 0x00000000
  flt R0, R1
  jf R0, .cond_else_147
  mov R0, 0x3F000000
  mov R1, [BP+2]
  fsub R0, R1
  cfi R0
  imul R0, -1
  jmp .cond_end_148
.cond_else_147:
  mov R0, [BP+2]
  mov R1, 0x3F000000
  fadd R0, R1
  cfi R0
.cond_end_148:
.return:
  mov SP, BP
  pop BP
  ret

__function_g_curve_s0:
  push BP
  mov BP, SP
  isub SP, 10
  mov R0, [BP+4]
  mov R1, [BP+5]
  fgt R0, R1
  jf R0, .cond_else_149
  mov R0, [BP+4]
  jmp .cond_end_150
.cond_else_149:
  mov R0, [BP+5]
.cond_end_150:
  mov [BP-1], R0
  mov R0, [BP+7]
  mov R1, [BP-1]
  fmul R0, R1
  mov R1, 0x3FC00000
  fmul R0, R1
  cfi R0
  iadd R0, 8
  mov [BP-3], R0
  mov R0, 0
  mov [BP-2], R0
.for_1592_start:
  mov R0, [BP-2]
  mov R1, [BP-3]
  ile R0, R1
  jf R0, .for_1592_end
  mov R0, [BP+6]
  mov R1, [BP+7]
  mov R2, [BP-2]
  cif R2
  fmul R1, R2
  mov R2, [BP-3]
  cif R2
  fdiv R1, R2
  fadd R0, R1
  mov [BP-4], R0
  mov R0, [BP+2]
  cif R0
  mov R1, [BP+4]
  mov [BP-5], R0
  mov [BP-6], R1
  mov R2, [BP-4]
  mov [SP], R2
  call __function_cosf
  mov R2, R0
  mov R0, [BP-5]
  mov R1, [BP-6]
  fmul R1, R2
  fadd R0, R1
  mov [BP-5], R0
  mov R0, [BP-5]
  mov [SP], R0
  call __function_g_round_s0
  mov [BP-5], R0
  mov R0, [BP+3]
  cif R0
  mov R1, [BP+5]
  mov [BP-6], R0
  mov [BP-7], R1
  mov R2, [BP-4]
  mov [SP], R2
  call __function_sinf
  mov R2, R0
  mov R0, [BP-6]
  mov R1, [BP-7]
  fmul R1, R2
  fsub R0, R1
  mov [BP-6], R0
  mov R0, [BP-6]
  mov [SP], R0
  call __function_g_round_s0
  mov [BP-6], R0
  mov R0, [BP+8]
  mov [SP+2], R0
  mov R0, [BP-5]
  mov [SP], R0
  mov R0, [BP-6]
  mov [SP+1], R0
  call __function_g_plot_s0
.for_1592_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1592_start
.for_1592_end:
  call __function_g_run_flush_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_setup_s0:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [global_snd_ready_s0]
  jf R0, .if_1608_end
  jmp .return
.if_1608_end:
  mov R0, 0
  mov [SP], R0
  call __function_select_sound
  mov R0, 0
  mov [SP], R0
  call __function_set_sound_loop_start
  mov R0, 1280
  mov [SP], R0
  call __function_set_sound_loop_end
  mov R0, 1
  mov [SP], R0
  call __function_set_sound_loop
  mov R0, 3
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  call __function_assign_channel_sound
  mov R0, 3
  mov [SP], R0
  call __function_select_channel
  mov R0, 0x3ECCCCCD
  mov [SP], R0
  call __function_set_channel_volume
  mov R0, 1
  mov [global_snd_ready_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_silence_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [global_snd_sounding_s0]
  jf R0, .if_1609_end
  mov R0, 3
  mov [SP], R0
  call __function_stop_channel
.if_1609_end:
  mov R0, 0
  mov [global_snd_sounding_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_wait_s0:
  push BP
  mov BP, SP
.for_1617_start:
  mov R0, [global_snd_active_s0]
  jf R0, .for_1617_end
  call __function_v32term_flush
  call __function_bas_end_frame_s0
.for_1617_continue:
  jmp .for_1617_start
.for_1617_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_add_s0:
  push BP
  mov BP, SP
  isub SP, 1
.for_1618_start:
  mov R0, [global_snd_qcount_s0]
  ige R0, 512
  jf R0, .for_1618_end
  call __function_bas_end_frame_s0
.for_1618_continue:
  jmp .for_1618_start
.for_1618_end:
  mov R0, [global_snd_active_s0]
  jt R0, .if_1619_end
  call __function_get_frame_counter
  mov [global_snd_base_s0], R0
  mov R0, 0x00000000
  mov [global_snd_tail_s0], R0
  mov R0, 0x00000000
  mov [global_snd_head_at_s0], R0
  mov R0, -1
  mov [global_snd_last_s0], R0
  mov R0, 1
  mov [global_snd_active_s0], R0
.if_1619_end:
  mov R0, [global_snd_qhead_s0]
  mov R1, [global_snd_qcount_s0]
  iadd R0, R1
  imod R0, 512
  mov [BP-1], R0
  mov R0, [BP+2]
  mov R1, global_snd_q_freq_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP+3]
  mov R1, global_snd_q_len_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
  mov R0, [BP+4]
  mov R1, global_snd_q_on_s0
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
  mov R0, [global_snd_qcount_s0]
  mov R1, R0
  iadd R1, 1
  mov [global_snd_qcount_s0], R1
  mov R0, [global_snd_qcount_s0]
  ieq R0, 1
  jf R0, .if_1620_end
  mov R0, [global_snd_tail_s0]
  mov [global_snd_head_at_s0], R0
.if_1620_end:
  mov R0, [global_snd_tail_s0]
  mov R1, [BP+3]
  fadd R0, R1
  mov [global_snd_tail_s0], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_hz_s0:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, 0
  mov [BP-2], R0
.for_1621_start:
  mov R0, [BP+2]
  ilt R0, 0
  jf R0, .for_1621_end
  mov R0, [BP+2]
  iadd R0, 12
  mov [BP+2], R0
  mov R0, [BP-2]
  mov R1, R0
  isub R1, 1
  mov [BP-2], R1
.for_1621_continue:
  jmp .for_1621_start
.for_1621_end:
  mov R0, __const_snd_oct0_s0
  mov R1, [BP+2]
  imod R1, 12
  iadd R0, R1
  mov R0, [R0]
  mov [BP-1], R0
  mov R0, [BP-2]
  mov R1, [BP+2]
  idiv R1, 12
  iadd R0, R1
  mov [BP-2], R0
.for_1622_start:
  mov R0, [BP-2]
  igt R0, 0
  jf R0, .for_1622_end
  mov R0, [BP-1]
  mov R1, 0x40000000
  fmul R0, R1
  mov [BP-1], R0
.for_1622_continue:
  mov R0, [BP-2]
  mov R1, R0
  isub R1, 1
  mov [BP-2], R1
  jmp .for_1622_start
.for_1622_end:
.for_1623_start:
  mov R0, [BP-2]
  ilt R0, 0
  jf R0, .for_1623_end
  mov R0, [BP-1]
  mov R1, 0x40000000
  fdiv R0, R1
  mov [BP-1], R0
.for_1623_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_1623_start
.for_1623_end:
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_note_s0:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, 0x46610000
  mov R1, [global_snd_tempo_s0]
  mov R2, [BP+3]
  imul R1, R2
  cif R1
  fdiv R0, R1
  mov [BP-1], R0
  mov R0, [BP-1]
  mov [BP-2], R0
.for_1624_start:
  mov R0, [BP+4]
  mov R1, R0
  isub R1, 1
  mov [BP+4], R1
  igt R0, 0
  jf R0, .for_1624_end
  mov R0, [BP-2]
  mov R1, 0x40000000
  fdiv R0, R1
  mov [BP-2], R0
  mov R0, [BP-1]
  mov R1, [BP-2]
  fadd R0, R1
  mov [BP-1], R0
.for_1624_continue:
  jmp .for_1624_start
.for_1624_end:
  mov R0, [BP+2]
  mov R1, 0x00000000
  fle R0, R1
  jf R0, .if_1625_else
  mov R0, 0x00000000
  mov [BP-3], R0
  jmp .if_1625_end
.if_1625_else:
  mov R0, [global_snd_mode_s0]
  ieq R0, 2
  jf R0, .cond_else_151
  mov R0, [BP-1]
  jmp .cond_end_152
.cond_else_151:
  mov R0, [global_snd_mode_s0]
  ieq R0, 0
  jf R0, .cond_else_153
  mov R0, [BP-1]
  mov R1, 0x3F400000
  fmul R0, R1
  jmp .cond_end_154
.cond_else_153:
  mov R0, [BP-1]
  mov R1, 0x3F600000
  fmul R0, R1
.cond_end_154:
.cond_end_152:
  mov [BP-3], R0
.if_1625_end:
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  mov R0, [BP-3]
  mov [SP+2], R0
  call __function_snd_add_s0
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_num_s0:
  push BP
  mov BP, SP
  isub SP, 3
  mov R0, 0
  mov [BP-1], R0
  mov R0, 0
  mov [BP-2], R0
.for_1626_start:
  mov R0, [BP+5]
  mov R0, [R0]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .for_1626_end
  mov R0, [BP+4]
  mov R1, [BP+5]
  mov R1, [R1]
  iadd R0, R1
  mov R0, [R0]
  mov [SP], R0
  call __function_bas_isdig_s0
  jf R0, .for_1626_end
  mov R0, [BP-1]
  imul R0, 10
  mov R1, [BP+4]
  mov R2, [BP+5]
  mov R2, [R2]
  iadd R1, R2
  mov R1, [R1]
  isub R1, 48
  iadd R0, R1
  mov [BP-1], R0
  mov R0, [BP+5]
  mov R1, [R0]
  mov R2, R1
  iadd R2, 1
  mov [R0], R2
  mov R0, R1
  mov R0, 1
  mov [BP-2], R0
  mov R0, [BP-1]
  igt R0, 100000
  jf R0, .if_1627_end
  mov R0, 100000
  mov [BP-1], R0
.if_1627_end:
.for_1626_continue:
  jmp .for_1626_start
.for_1626_end:
  mov R0, [BP-2]
  jf R0, .cond_else_155
  mov R0, [BP-1]
  jmp .cond_end_156
.cond_else_155:
  mov R0, -1
.cond_end_156:
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_dots_s0:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 0
  mov [BP-1], R0
.for_1628_start:
  mov R0, [BP+5]
  mov R0, [R0]
  mov R1, [BP+2]
  ilt R0, R1
  jf R0, .for_1628_end
  mov R0, [BP+4]
  mov R1, [BP+5]
  mov R1, [R1]
  iadd R0, R1
  mov R0, [R0]
  ieq R0, 46
  jf R0, .for_1628_end
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  mov R0, [BP+5]
  mov R1, [R0]
  mov R2, R1
  iadd R2, 1
  mov [R0], R2
  mov R0, R1
.for_1628_continue:
  jmp .for_1628_start
.for_1628_end:
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_snd_upper_s0:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  ige R0, 97
  jf R0, .cond_else_157
  mov R0, [BP+2]
  ile R0, 122
  jf R0, .cond_else_157
  mov R0, [BP+2]
  isub R0, 32
  jmp .cond_end_158
.cond_else_157:
  mov R0, [BP+2]
.cond_end_158:
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_wait_end_s0:
  push BP
  mov BP, SP
  isub SP, 13
  call __function_v32term_flush
  call __function_kb_probe_s0
  mov R0, 0
  mov [global_kb_qn_s0], R0
.for_1684_start:
  call __function_bas_end_frame_s0
  call __function_bas_any_key_s0
  jf R0, .if_1685_end
  jmp .for_1684_end
.if_1685_end:
  mov R0, 0
  mov [BP-7], R0
  mov R0, 0
  mov [SP], R0
  lea R0, [BP-11]
  mov [SP+1], R0
  call __function_bas_read_pad_s0
  jf R0, .if_1686_end
  mov R0, [BP-7]
  jf R0, .if_1686_end
  jmp .for_1684_end
.if_1686_end:
.for_1684_continue:
  jmp .for_1684_start
.for_1684_end:
  call __function_bas_end_frame_s0
  call __function_v32_restart
.return:
  mov SP, BP
  pop BP
  ret

__function_bas_finish_files_s0:
  push BP
  mov BP, SP
.return:
  mov SP, BP
  pop BP
  ret

__function_v32_main_exit:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [SP], R0
  call __function_exit
.return:
  mov SP, BP
  pop BP
  ret

__function_malloc:
  push BP
  mov BP, SP
  isub SP, 3
  mov R0, [global___threaded]
  mov [BP-2], R0
  mov R0, [BP-2]
  jf R0, .if_67_end
  mov R0, global___v32_heap_lock
  mov [SP], R0
  call __function___v32_lock
.if_67_end:
  mov R0, [BP+2]
  mov [SP], R0
  call __function_malloc_u_s2
  mov [BP-1], R0
  mov R0, [BP-2]
  jf R0, .if_68_end
  mov R0, global___v32_heap_lock
  mov [SP], R0
  call __function___v32_unlock
.if_68_end:
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_free:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [global___threaded]
  mov [BP-1], R0
  mov R0, [BP-1]
  jf R0, .if_69_end
  mov R0, global___v32_heap_lock
  mov [SP], R0
  call __function___v32_lock
.if_69_end:
  mov R0, [BP+2]
  mov [SP], R0
  call __function_free_u_s2
  mov R0, [BP-1]
  jf R0, .if_70_end
  mov R0, global___v32_heap_lock
  mov [SP], R0
  call __function___v32_unlock
.if_70_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_next_of_s2:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  iadd R0, 3
  mov R1, [BP+2]
  mov R1, [R1]
  iadd R0, R1
  mov [BP-1], R0
  mov R0, [BP-1]
  iadd R0, 3
  mov R1, [global_heap_end_s2]
  ile R0, R1
  jf R0, .cond_else_0
  mov R0, [BP-1]
  jmp .cond_end_1
.cond_else_0:
  mov R0, 0
.cond_end_1:
.return:
  mov SP, BP
  pop BP
  ret

__function_fl_add_s2:
  push BP
  mov BP, SP
  mov R0, [global_flist_s2]
  mov R1, [BP+2]
  mov [R1+3], R0
  mov R0, 0
  mov R1, [BP+2]
  mov [R1+4], R0
  mov R0, [global_flist_s2]
  jf R0, .if_1_end
  mov R0, [BP+2]
  mov R1, [global_flist_s2]
  mov [R1+4], R0
.if_1_end:
  mov R0, [BP+2]
  mov [global_flist_s2], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_fl_del_s2:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  mov R0, [R0+4]
  jf R0, .if_2_else
  mov R0, [BP+2]
  mov R0, [R0+3]
  mov R1, [BP+2]
  mov R1, [R1+4]
  mov [R1+3], R0
  jmp .if_2_end
.if_2_else:
  mov R0, [BP+2]
  mov R0, [R0+3]
  mov [global_flist_s2], R0
.if_2_end:
  mov R0, [BP+2]
  mov R0, [R0+3]
  jf R0, .if_3_end
  mov R0, [BP+2]
  mov R0, [R0+4]
  mov R1, [BP+2]
  mov R1, [R1+3]
  mov [R1+4], R0
.if_3_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_heap_init_s2:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [global_heap_fixed_s2]
  jt R0, .if_4_end
  call __function___v32_have_kernel
  jf R0, .if_4_end
  mov R0, 0
  mov [SP], R0
  call __function_sbrk
  mov [BP-1], R0
  mov R0, [BP-1]
  ine R0, -1
  jf R0, .if_5_end
  mov R0, 2
  mov [global_heap_mode_s2], R0
  mov R0, [BP-1]
  mov [global_heap_start_s2], R0
  mov R0, [BP-1]
  isub R0, 1
  mov [global_heap_end_s2], R0
  mov R0, 0
  mov [global_flist_s2], R0
  mov [global_last_s2], R0
  mov [global_first_s2], R0
  jmp .return
.if_5_end:
.if_4_end:
  mov R0, 1
  mov [global_heap_mode_s2], R0
  mov R0, [global_heap_start_s2]
  mov [global_first_s2], R0
  mov R0, [global_heap_end_s2]
  mov R1, [global_heap_start_s2]
  isub R0, R1
  iadd R0, 1
  isub R0, 3
  mov R1, [global_first_s2]
  mov [R1], R0
  mov R0, 1
  mov R1, [global_first_s2]
  mov [R1+1], R0
  mov R0, 0
  mov R1, [global_first_s2]
  mov [R1+2], R0
  mov R0, [global_first_s2]
  mov [global_last_s2], R0
  mov R0, 0
  mov [global_flist_s2], R0
  mov R0, [global_first_s2]
  mov [SP], R0
  call __function_fl_add_s2
.return:
  mov SP, BP
  pop BP
  ret

__function_heap_grow_s2:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, [global_heap_mode_s2]
  ine R0, 2
  jf R0, .if_6_end
  mov R0, 0
  jmp .return
.if_6_end:
  mov R0, [BP+2]
  iadd R0, 3
  mov [BP-1], R0
  mov R0, [global_last_s2]
  jf R0, .if_7_end
  mov R0, [global_last_s2]
  mov R0, [R0+1]
  jf R0, .if_7_end
  mov R0, [BP-1]
  mov R1, [global_last_s2]
  mov R1, [R1]
  iadd R1, 3
  isub R0, R1
  mov [BP-1], R0
.if_7_end:
  mov R0, [BP-1]
  ilt R0, 4096
  jf R0, .if_8_end
  mov R0, 4096
  mov [BP-1], R0
.if_8_end:
  mov R0, [BP-1]
  mov [SP], R0
  call __function_sbrk
  mov [BP-2], R0
  mov R0, [BP-2]
  ieq R0, -1
  jf R0, .if_9_end
  mov R0, 0
  jmp .return
.if_9_end:
  mov R0, [BP-2]
  mov R1, [global_heap_end_s2]
  iadd R1, 1
  ine R0, R1
  jf R0, .if_10_end
  mov R0, [BP-2]
  mov R1, [global_heap_end_s2]
  iadd R1, 1
  isub R0, R1
  mov [BP-3], R0
  mov R0, [BP-3]
  ilt R0, 3
  jt R0, .skip_2
  mov R0, [global_first_s2]
  jt R0, .if_11_else
.skip_2:
  mov R0, [global_first_s2]
  jt R0, .if_12_else
  mov R0, [BP-3]
  ige R0, 0
  jf R0, .if_12_else
  mov R0, [BP-2]
  mov [global_heap_start_s2], R0
  mov R0, [BP-2]
  isub R0, 1
  mov [global_heap_end_s2], R0
  jmp .if_12_end
.if_12_else:
  mov R0, 0
  jmp .return
.if_12_end:
  jmp .if_11_end
.if_11_else:
  mov R0, [global_heap_end_s2]
  iadd R0, 1
  mov [BP-4], R0
  mov R0, [BP-3]
  isub R0, 3
  mov R1, [BP-4]
  mov [R1], R0
  mov R0, 0
  mov R1, [BP-4]
  mov [R1+1], R0
  mov R0, [global_last_s2]
  mov R1, [BP-4]
  mov [R1+2], R0
  mov R0, [BP-4]
  mov [global_last_s2], R0
  mov R0, [BP-2]
  isub R0, 1
  mov [global_heap_end_s2], R0
.if_11_end:
.if_10_end:
  mov R0, [global_last_s2]
  jf R0, .if_13_else
  mov R0, [global_last_s2]
  mov R0, [R0+1]
  jf R0, .if_13_else
  mov R0, [global_last_s2]
  mov R1, [R0]
  mov R2, [BP-1]
  iadd R1, R2
  mov [R0], R1
  mov R0, R1
  jmp .if_13_end
.if_13_else:
  mov R0, [global_heap_end_s2]
  iadd R0, 1
  mov [BP-3], R0
  mov R0, [BP-1]
  isub R0, 3
  mov R1, [BP-3]
  mov [R1], R0
  mov R0, 1
  mov R1, [BP-3]
  mov [R1+1], R0
  mov R0, [global_last_s2]
  mov R1, [BP-3]
  mov [R1+2], R0
  mov R0, [global_first_s2]
  jt R0, .if_14_end
  mov R0, [BP-3]
  mov [global_first_s2], R0
.if_14_end:
  mov R0, [BP-3]
  mov [global_last_s2], R0
  mov R0, [BP-3]
  mov [SP], R0
  call __function_fl_add_s2
.if_13_end:
  mov R0, [global_heap_end_s2]
  mov R1, [BP-1]
  iadd R0, R1
  mov [global_heap_end_s2], R0
  mov R0, 1
.return:
  mov SP, BP
  pop BP
  ret

__function_heap_trim_s2:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [global_heap_mode_s2]
  ine R0, 2
  jt R0, .skip_3
  mov R0, [global_last_s2]
  jf R0, .skip_3
  mov R0, [global_last_s2]
  mov R0, [R0+1]
  jf R0, .skip_3
  mov R0, [global_last_s2]
  mov R0, [R0]
  ilt R0, 16384
  jt R0, .skip_3
  mov R0, [global___threaded]
  jf R0, .if_15_end
.skip_3:
  jmp .return
.if_15_end:
  mov R0, [global_last_s2]
  mov R0, [R0]
  isub R0, 4096
  mov [BP-1], R0
  mov R0, [BP-1]
  imul R0, -1
  mov [SP], R0
  call __function_sbrk
  ieq R0, -1
  jf R0, .if_16_end
  jmp .return
.if_16_end:
  mov R0, [global_last_s2]
  mov R1, [R0]
  mov R2, [BP-1]
  isub R1, R2
  mov [R0], R1
  mov R0, R1
  mov R0, [global_heap_end_s2]
  mov R1, [BP-1]
  isub R0, R1
  mov [global_heap_end_s2], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_carve_s2:
  push BP
  mov BP, SP
  isub SP, 3
  mov R0, [BP+2]
  mov R0, [R0]
  mov R1, [BP+3]
  iadd R1, 3
  iadd R1, 2
  ige R0, R1
  jf R0, .if_17_end
  mov R0, [BP+2]
  iadd R0, 3
  mov R1, [BP+3]
  iadd R0, R1
  mov [BP-1], R0
  mov R0, [BP+2]
  mov R0, [R0]
  mov R1, [BP+3]
  isub R0, R1
  isub R0, 3
  mov R1, [BP-1]
  mov [R1], R0
  mov R0, 1
  mov R1, [BP-1]
  mov [R1+1], R0
  mov R0, [BP+2]
  mov R1, [BP-1]
  mov [R1+2], R0
  mov R0, [BP+3]
  mov R1, [BP+2]
  mov [R1], R0
  mov R0, [BP-1]
  mov [SP], R0
  call __function_next_of_s2
  mov [BP-2], R0
  mov R0, [BP-2]
  jf R0, .if_18_end
  mov R0, [BP-2]
  mov R0, [R0+1]
  jf R0, .if_18_end
  mov R0, [BP-2]
  mov [SP], R0
  call __function_fl_del_s2
  mov R0, [global_last_s2]
  mov R1, [BP-2]
  ieq R0, R1
  jf R0, .if_19_end
  mov R0, [BP-1]
  mov [global_last_s2], R0
.if_19_end:
  mov R0, [BP-1]
  mov R1, [R0]
  mov R2, 3
  mov R3, [BP-2]
  mov R3, [R3]
  iadd R2, R3
  iadd R1, R2
  mov [R0], R1
  mov R0, R1
  mov R0, [BP-1]
  mov [SP], R0
  call __function_next_of_s2
  mov [BP-2], R0
.if_18_end:
  mov R0, [BP-2]
  jf R0, .if_20_end
  mov R0, [BP-1]
  mov R1, [BP-2]
  mov [R1+2], R0
.if_20_end:
  mov R0, [global_last_s2]
  mov R1, [BP+2]
  ieq R0, R1
  jf R0, .if_21_end
  mov R0, [BP-1]
  mov [global_last_s2], R0
.if_21_end:
  mov R0, [BP-1]
  mov [SP], R0
  call __function_fl_add_s2
.if_17_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_best_fit_s2:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, 0
  mov [BP-2], R0
  mov R0, [global_flist_s2]
  mov [BP-1], R0
.for_22_start:
  mov R0, [BP-1]
  jf R0, .for_22_end
  mov R0, [BP-1]
  mov R0, [R0]
  mov R1, [BP+2]
  ige R0, R1
  jf R0, .if_23_end
  mov R0, [BP-2]
  jf R0, .skip_4
  mov R0, [BP-1]
  mov R0, [R0]
  mov R1, [BP-2]
  mov R1, [R1]
  ilt R0, R1
  jf R0, .if_23_end
.skip_4:
  mov R0, [BP-1]
  mov [BP-2], R0
  mov R0, [BP-1]
  mov R0, [R0]
  mov R1, [BP+2]
  ieq R0, R1
  jf R0, .if_24_end
  jmp .for_22_end
.if_24_end:
.if_23_end:
.for_22_continue:
  mov R0, [BP-1]
  mov R0, [R0+3]
  mov [BP-1], R0
  jmp .for_22_start
.for_22_end:
  mov R0, [BP-2]
.return:
  mov SP, BP
  pop BP
  ret

__function_malloc_u_s2:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [global_heap_mode_s2]
  jt R0, .if_25_end
  call __function_heap_init_s2
.if_25_end:
  mov R0, [BP+2]
  xor R0, 0x80000000
  ilt R0, -2147483646
  jf R0, .if_26_end
  mov R0, 2
  mov [BP+2], R0
.if_26_end:
  mov R0, [BP+2]
  mov [SP], R0
  call __function_best_fit_s2
  mov [BP-1], R0
  mov R0, [BP-1]
  jt R0, .if_27_end
  mov R0, [BP+2]
  mov [SP], R0
  call __function_heap_grow_s2
  jf R0, .if_27_end
  mov R0, [BP+2]
  mov [SP], R0
  call __function_best_fit_s2
  mov [BP-1], R0
.if_27_end:
  mov R0, [BP-1]
  jt R0, .if_28_end
  mov R0, 12
  mov [BP-2], R0
  call __function___errno
  mov R1, R0
  mov R0, [BP-2]
  mov [R1], R0
  mov R0, 0
  jmp .return
.if_28_end:
  mov R0, [BP-1]
  mov [SP], R0
  call __function_fl_del_s2
  mov R0, [BP-1]
  mov [SP], R0
  mov R0, [BP+2]
  mov [SP+1], R0
  call __function_carve_s2
  mov R0, 0
  mov R1, [BP-1]
  mov [R1+1], R0
  mov R0, [BP-1]
  iadd R0, 3
.return:
  mov SP, BP
  pop BP
  ret

__function_free_u_s2:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [BP+2]
  jt R0, .if_29_end
  jmp .return
.if_29_end:
  mov R0, [BP+2]
  isub R0, 3
  mov [BP-1], R0
  mov R0, 1
  mov R1, [BP-1]
  mov [R1+1], R0
  mov R0, [BP-1]
  mov [SP], R0
  call __function_next_of_s2
  mov [BP-2], R0
  mov R0, [BP-2]
  jf R0, .if_30_end
  mov R0, [BP-2]
  mov R0, [R0+1]
  jf R0, .if_30_end
  mov R0, [BP-2]
  mov [SP], R0
  call __function_fl_del_s2
  mov R0, [global_last_s2]
  mov R1, [BP-2]
  ieq R0, R1
  jf R0, .if_31_end
  mov R0, [BP-1]
  mov [global_last_s2], R0
.if_31_end:
  mov R0, [BP-1]
  mov R1, [R0]
  mov R2, 3
  mov R3, [BP-2]
  mov R3, [R3]
  iadd R2, R3
  iadd R1, R2
  mov [R0], R1
  mov R0, R1
  mov R0, [BP-1]
  mov [SP], R0
  call __function_next_of_s2
  mov [BP-2], R0
  mov R0, [BP-2]
  jf R0, .if_32_end
  mov R0, [BP-1]
  mov R1, [BP-2]
  mov [R1+2], R0
.if_32_end:
.if_30_end:
  mov R0, [BP-1]
  mov R0, [R0+2]
  mov [BP-3], R0
  mov R0, [BP-3]
  jf R0, .if_33_else
  mov R0, [BP-3]
  mov R0, [R0+1]
  jf R0, .if_33_else
  mov R0, [global_last_s2]
  mov R1, [BP-1]
  ieq R0, R1
  jf R0, .if_34_end
  mov R0, [BP-3]
  mov [global_last_s2], R0
.if_34_end:
  mov R0, [BP-3]
  mov R1, [R0]
  mov R2, 3
  mov R3, [BP-1]
  mov R3, [R3]
  iadd R2, R3
  iadd R1, R2
  mov [R0], R1
  mov R0, R1
  mov R0, [BP-3]
  mov [SP], R0
  call __function_next_of_s2
  mov [BP-2], R0
  mov R0, [BP-2]
  jf R0, .if_35_end
  mov R0, [BP-3]
  mov R1, [BP-2]
  mov [R1+2], R0
.if_35_end:
  mov R0, [BP-3]
  mov [BP-1], R0
  jmp .if_33_end
.if_33_else:
  mov R0, [BP-1]
  mov [SP], R0
  call __function_fl_add_s2
.if_33_end:
  mov R0, [BP-1]
  mov R1, [global_last_s2]
  ieq R0, R1
  jf R0, .if_36_end
  call __function_heap_trim_s2
.if_36_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_calloc:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, [BP+2]
  mov R1, [BP+3]
  imul R0, R1
  mov [BP-1], R0
  mov R0, [BP+2]
  jf R0, .if_37_end
  mov R0, [BP-1]
  mov R1, [BP+2]
  call __v32cc_udivmod
  xor R0, 0x80000000
  mov R1, [BP+3]
  xor R1, 0x80000000
  ine R0, R1
  jf R0, .if_37_end
  mov R0, 12
  mov [BP-3], R0
  call __function___errno
  mov R1, R0
  mov R0, [BP-3]
  mov [R1], R0
  mov R0, 0
  jmp .return
.if_37_end:
  mov R0, [BP-1]
  mov [SP], R0
  call __function_malloc
  mov [BP-2], R0
  mov R0, [BP-2]
  jf R0, .if_38_end
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, [BP-1]
  jf R0, .cond_else_5
  mov R0, [BP-1]
  jmp .cond_end_6
.cond_else_5:
  mov R0, 1
.cond_end_6:
  mov [SP+2], R0
  call __function_memset
.if_38_end:
  mov R0, [BP-2]
.return:
  mov SP, BP
  pop BP
  ret

__function_atanf:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [SP], R0
  call __function_atan
.return:
  mov SP, BP
  pop BP
  ret

__function_cosf:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [SP], R0
  call __function_cos
.return:
  mov SP, BP
  pop BP
  ret

__function_sinf:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [SP], R0
  call __function_sin
.return:
  mov SP, BP
  pop BP
  ret

__function_fabsf:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [SP], R0
  call __function_fabs
.return:
  mov SP, BP
  pop BP
  ret

__function_floorf:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [SP], R0
  call __function_floor
.return:
  mov SP, BP
  pop BP
  ret

__function_sbrk:
  push BP
  mov BP, SP
  isub SP, 6
  call __function___v32_have_kernel
  jt R0, .if_144_end
  mov R0, 12
  mov [BP-2], R0
  call __function___errno
  mov R1, R0
  mov R0, [BP-2]
  mov [R1], R0
  mov R0, -1
  jmp .return
.if_144_end:
  mov R0, 12
  mov [SP], R0
  mov R0, [BP+2]
  mov [SP+1], R0
  mov R0, 0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function___v32_syscall
  mov [BP-1], R0
  mov R0, [BP-1]
  ilt R0, 0
  jf R0, .if_145_end
  mov R0, 12
  mov [BP-2], R0
  call __function___errno
  mov R1, R0
  mov R0, [BP-2]
  mov [R1], R0
  mov R0, -1
  jmp .return
.if_145_end:
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function_exit:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [global___v32_exit_status], R0
.for_72_start:
  mov R0, [global_n_exit_fns_s17]
  jf R0, .for_72_end
  mov R0, global_exit_fns_s17
  mov R1, [global_n_exit_fns_s17]
  isub R1, 1
  mov [global_n_exit_fns_s17], R1
  iadd R0, R1
  mov R0, [R0]
  call R0
.for_72_continue:
  jmp .for_72_start
.for_72_end:
  mov R0, [BP+2]
  mov [SP], R0
  call __function__Exit
.return:
  mov SP, BP
  pop BP
  ret

__function__Exit:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [BP+2]
  mov [global___v32_exit_status], R0
  call __function___v32_have_kernel
  jf R0, .if_70_end
  mov R0, 2
  mov [SP], R0
  mov R0, [BP+2]
  mov [SP+1], R0
  mov R0, 0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function___v32_syscall
.if_70_end:
.for_71_start:
  hlt
.for_71_continue:
  jmp .for_71_start
.for_71_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_memcpy:
  push BP
  mov BP, SP
  mov R0, [BP+4]
  jf R0, .if_1_end
  mov CR, [BP+4]
  mov DR, [BP+2]
  mov SR, [BP+3]
  movs
.if_1_end:
  mov R0, [BP+2]
.return:
  mov SP, BP
  pop BP
  ret

__function_memmove:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, [BP+2]
  mov [BP-1], R0
  mov R0, [BP+3]
  mov [BP-2], R0
  mov R0, [BP-1]
  mov R1, [BP-2]
  ilt R0, R1
  jt R0, .skip_0
  mov R0, [BP-1]
  mov R1, [BP-2]
  mov R2, [BP+4]
  iadd R1, R2
  ige R0, R1
  jf R0, .if_2_else
.skip_0:
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+4]
  mov [SP+2], R0
  call __function_memcpy
  jmp .if_2_end
.if_2_else:
.for_3_start:
  mov R0, [BP+4]
  mov R1, R0
  isub R1, 1
  mov [BP+4], R1
  jf R0, .for_3_end
  mov R0, [BP-2]
  mov R1, [BP+4]
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP-1]
  mov R2, [BP+4]
  iadd R1, R2
  mov [R1], R0
.for_3_continue:
  jmp .for_3_start
.for_3_end:
.if_2_end:
  mov R0, [BP+2]
.return:
  mov SP, BP
  pop BP
  ret

__function_memset:
  push BP
  mov BP, SP
  mov R0, [BP+4]
  jf R0, .if_4_end
  mov CR, [BP+4]
  mov DR, [BP+2]
  mov SR, [BP+3]
  sets
.if_4_end:
  mov R0, [BP+2]
.return:
  mov SP, BP
  pop BP
  ret

__function_strlen:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [BP-1], R0
.for_9_start:
  mov R0, [BP-1]
  mov R0, [R0]
  jf R0, .for_9_end
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
.for_9_continue:
  jmp .for_9_start
.for_9_end:
  mov R0, [BP-1]
  mov R1, [BP+2]
  isub R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_init:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [global_v32term_ready_s27]
  jf R0, .if_30_end
  jmp .return
.if_30_end:
  mov R0, 1
  mov [global_v32term_ready_s27], R0
  call __function_v32term_define_font_s27
  call __function_v32term_clear
  call __function_v32term_redraw
  mov R0, 0
  mov [global_v32term_tty_y_s27], R0
  mov R0, 0
  mov [global_v32term_tty_x_s27], R0
  mov R0, 0
  mov [global_v32term_tty_attr_s27], R0
  mov R0, 0
  mov [SP], R0
  call __function_select_gamepad
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_flush:
  push BP
  mov BP, SP
  isub SP, 11
  mov R0, [global_v32term_ready_s27]
  jt R0, .if_47_end
  call __function_v32term_init
.if_47_end:
  mov R0, [global_v32term_dirty]
  jt R0, .if_48_end
  jmp .return
.if_48_end:
  mov R0, -1
  mov [SP], R0
  call __function_select_texture
  mov R0, 0x3F4CCCCD
  mov [SP], R0
  mov R0, 0x3F800000
  mov [SP+1], R0
  call __function_set_drawing_scale
  mov R0, [global_v32term_dirty_first]
  imod R0, 80
  imul R0, 8
  mov [BP-7], R0
  mov R0, [global_v32term_dirty_first]
  idiv R0, 80
  imul R0, 15
  mov [BP-8], R0
  mov R0, [global_v32term_dirty_first]
  mov [BP-1], R0
.for_49_start:
  mov R0, [BP-1]
  mov R1, [global_v32term_dirty_last]
  ile R0, R1
  jf R0, .for_49_end
  mov R0, global_v32term_want
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-2], R0
  mov R0, [BP-2]
  mov R1, global_v32term_shown
  mov R2, [BP-1]
  iadd R1, R2
  mov R1, [R1]
  ine R0, R1
  jf R0, .if_50_end
  call __function_v32term_gpu_room_s27
  ilt R0, 2000
  jf R0, .if_51_end
  call __function_end_frame
.if_51_end:
  mov R0, [BP-2]
  and R0, 255
  mov [BP-3], R0
  mov R0, global_v32term_palette
  mov R1, [BP-2]
  mov R2, R1
  ilt R2, 0
  imul R2, -1
  xor R1, R2
  shl R1, -12
  xor R1, R2
  and R1, 15
  iadd R0, R1
  mov R0, [R0]
  mov [BP-4], R0
  mov R0, [global_v32term_paper]
  mov [BP-5], R0
  mov R0, [BP-2]
  and R0, 256
  jf R0, .if_52_end
  mov R0, [BP-4]
  mov [BP-6], R0
  mov R0, [BP-5]
  mov [BP-4], R0
  mov R0, [BP-6]
  mov [BP-5], R0
.if_52_end:
  mov R0, 768
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-5]
  mov [SP], R0
  call __function_set_multiply_color
  mov R0, [BP-7]
  mov [SP], R0
  mov R0, [BP-8]
  mov [SP+1], R0
  call __function_draw_region_zoomed_at
  mov R0, [BP-3]
  igt R0, 32
  jf R0, .if_53_else
  mov R0, [BP-3]
  ilt R0, 127
  jf R0, .if_53_else
  mov R0, 256
  mov R1, [BP-3]
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-4]
  mov [SP], R0
  call __function_set_multiply_color
  mov R0, [BP-7]
  mov [SP], R0
  mov R0, [BP-8]
  mov [SP+1], R0
  call __function_draw_region_zoomed_at
  mov R0, [BP-3]
  mov [SP], R0
  call __function_v32term_tail_kind_s27
  mov [BP-9], R0
  mov R0, [BP-9]
  ine R0, 0
  jf R0, .if_54_end
  mov R0, 512
  mov R1, [BP-3]
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-7]
  mov [SP], R0
  mov R0, [BP-8]
  iadd R0, 13
  mov [SP+1], R0
  call __function_draw_region_zoomed_at
  mov R0, [BP-9]
  ieq R0, 2
  jf R0, .if_55_end
  mov R0, 1024
  mov R1, [BP-3]
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-7]
  mov [SP], R0
  mov R0, [BP-8]
  iadd R0, 13
  iadd R0, 1
  mov [SP+1], R0
  call __function_draw_region_zoomed_at
.if_55_end:
.if_54_end:
  jmp .if_53_end
.if_53_else:
  mov R0, [BP-3]
  ige R0, 17
  jf R0, .if_56_end
  mov R0, [BP-3]
  ile R0, 20
  jf R0, .if_56_end
  mov R0, 769
  mov R1, [BP-3]
  isub R1, 17
  imul R1, 2
  iadd R0, R1
  mov R1, [BP-1]
  idiv R1, 80
  and R1, 1
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-4]
  mov [SP], R0
  call __function_set_multiply_color
  mov R0, 0x3F800000
  mov [SP], R0
  mov R0, 0x3F800000
  mov [SP+1], R0
  call __function_set_drawing_scale
  mov R0, [BP-7]
  mov [SP], R0
  mov R0, [BP-8]
  mov [SP+1], R0
  call __function_draw_region_zoomed_at
  mov R0, 0x3F4CCCCD
  mov [SP], R0
  mov R0, 0x3F800000
  mov [SP+1], R0
  call __function_set_drawing_scale
.if_56_end:
.if_53_end:
  mov R0, [BP-2]
  mov R1, global_v32term_shown
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.if_50_end:
  mov R0, [BP-7]
  iadd R0, 8
  mov [BP-7], R0
  mov R0, [BP-7]
  ige R0, 640
  jf R0, .if_57_end
  mov R0, 0
  mov [BP-7], R0
  mov R0, [BP-8]
  iadd R0, 15
  mov [BP-8], R0
.if_57_end:
.for_49_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_49_start
.for_49_end:
  mov R0, -1
  mov [SP], R0
  call __function_set_multiply_color
  mov R0, 0x3F800000
  mov [SP], R0
  mov R0, 0x3F800000
  mov [SP+1], R0
  call __function_set_drawing_scale
  mov R0, 0
  mov [global_v32term_dirty], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_v32osk_getkey_titled:
  push BP
  mov BP, SP
  isub SP, 9
  call __function_v32term_init
  mov R0, global_v32osk_saved_s27
  mov [SP], R0
  call __function_v32term_save
  mov R0, 15
  mov [BP-1], R0
  mov R0, [global_v32term_tty_y_s27]
  mov R1, [BP-1]
  isub R1, 1
  ige R0, R1
  jf R0, .if_89_end
  mov R0, 1
  mov [BP-1], R0
.if_89_end:
  mov R0, 19
  mov [BP-2], R0
  mov R0, -1
  mov [BP-3], R0
  mov R0, 0
  mov [BP-4], R0
.for_90_start:
  mov R0, [BP-3]
  ilt R0, 0
  jf R0, .for_90_end
  mov R0, [BP-1]
  mov [SP], R0
  mov R0, [BP-2]
  mov [SP+1], R0
  mov R0, [BP+2]
  mov [SP+2], R0
  mov R0, [BP-4]
  mov [SP+3], R0
  call __function_v32osk_draw_s27
  call __function_v32pad_poll
  mov R0, 0
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_91_end
  mov R0, [global_v32osk_col_s27]
  iadd R0, 12
  isub R0, 1
  imod R0, 12
  mov [global_v32osk_col_s27], R0
.if_91_end:
  mov R0, 1
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_92_end
  mov R0, [global_v32osk_col_s27]
  iadd R0, 1
  imod R0, 12
  mov [global_v32osk_col_s27], R0
.if_92_end:
  mov R0, 2
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_93_end
  mov R0, [global_v32osk_row_s27]
  iadd R0, 4
  isub R0, 1
  imod R0, 4
  mov [global_v32osk_row_s27], R0
.if_93_end:
  mov R0, 3
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_94_end
  mov R0, [global_v32osk_row_s27]
  iadd R0, 1
  imod R0, 4
  mov [global_v32osk_row_s27], R0
.if_94_end:
  mov R0, 8
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_95_end
  mov R0, [global_v32osk_shifted_s27]
  bnot R0
  mov [global_v32osk_shifted_s27], R0
.if_95_end:
  mov R0, 9
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_96_end
  mov R0, [BP-4]
  bnot R0
  mov [BP-4], R0
.if_96_end:
  mov R0, 4
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_97_end
  mov R0, [global_v32osk_shifted_s27]
  jf R0, .cond_else_10
  mov R0, global_v32osk_shift_s27
  mov R1, [global_v32osk_row_s27]
  iadd R0, R1
  mov R0, [R0]
  jmp .cond_end_11
.cond_else_10:
  mov R0, global_v32osk_plain_s27
  mov R1, [global_v32osk_row_s27]
  iadd R0, R1
  mov R0, [R0]
.cond_end_11:
  mov [BP-5], R0
  mov R0, [BP-5]
  mov R1, [global_v32osk_col_s27]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-3], R0
  mov R0, [BP-4]
  jf R0, .if_98_end
  mov R0, [BP-3]
  and R0, 31
  mov [BP-3], R0
.if_98_end:
.if_97_end:
  mov R0, 5
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_99_end
  mov R0, 27
  mov [BP-3], R0
.if_99_end:
  mov R0, 6
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_100_end
  mov R0, 8
  mov [BP-3], R0
.if_100_end:
  mov R0, 7
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_101_end
  mov R0, 32
  mov [BP-3], R0
.if_101_end:
  mov R0, 10
  mov [SP], R0
  call __function_v32pad_hit
  jf R0, .if_102_end
  mov R0, 10
  mov [BP-3], R0
.if_102_end:
.for_90_continue:
  jmp .for_90_start
.for_90_end:
  mov R0, global_v32osk_saved_s27
  mov [SP], R0
  call __function_v32term_restore
  call __function_v32term_flush
  mov R0, [BP-3]
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_gpu_room_s27:
  push BP
  mov BP, SP
  in R0, GPU_RemainingPixels
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_tail_kind_s27:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  ieq R0, 103
  jt R0, .skip_1
  mov R0, [BP+2]
  ieq R0, 106
  jt R0, .skip_1
  mov R0, [BP+2]
  ieq R0, 112
  jt R0, .skip_1
  mov R0, [BP+2]
  ieq R0, 113
  jt R0, .skip_1
  mov R0, [BP+2]
  ieq R0, 121
  jf R0, .if_23_end
.skip_1:
  mov R0, 2
  jmp .return
.if_23_end:
  mov R0, [BP+2]
  ieq R0, 44
  jt R0, .skip_2
  mov R0, [BP+2]
  ieq R0, 81
  jt R0, .skip_2
  mov R0, [BP+2]
  ieq R0, 95
  jf R0, .if_24_end
.skip_2:
  mov R0, 1
  jmp .return
.if_24_end:
  mov R0, 0
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_region_min_x_s27:
  push BP
  mov BP, SP
  in R0, GPU_RegionMinX
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_region_min_y_s27:
  push BP
  mov BP, SP
  in R0, GPU_RegionMinY
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_define_font_s27:
  push BP
  mov BP, SP
  isub SP, 11
  mov R0, -1
  mov [SP], R0
  call __function_select_texture
  mov R0, 33
  mov [BP-1], R0
.for_25_start:
  mov R0, [BP-1]
  ilt R0, 127
  jf R0, .for_25_end
  mov R0, [BP-1]
  mov [SP], R0
  call __function_select_region
  call __function_v32term_region_min_x_s27
  mov [BP-2], R0
  call __function_v32term_region_min_y_s27
  mov [BP-3], R0
  mov R0, 256
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP-3]
  iadd R0, 3
  mov [SP+1], R0
  mov R0, [BP-2]
  iadd R0, 9
  mov [SP+2], R0
  mov R0, [BP-3]
  iadd R0, 3
  iadd R0, 13
  isub R0, 1
  mov [SP+3], R0
  mov R0, [BP-2]
  mov [SP+4], R0
  mov R0, [BP-3]
  iadd R0, 3
  mov [SP+5], R0
  call __function_define_region
  mov R0, [BP-1]
  mov [SP], R0
  call __function_v32term_tail_kind_s27
  mov [BP-4], R0
  mov R0, [BP-4]
  ieq R0, 1
  jf R0, .if_26_else
  mov R0, 512
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP-3]
  iadd R0, 16
  mov [SP+1], R0
  mov R0, [BP-2]
  iadd R0, 9
  mov [SP+2], R0
  mov R0, [BP-3]
  iadd R0, 17
  mov [SP+3], R0
  mov R0, [BP-2]
  mov [SP+4], R0
  mov R0, [BP-3]
  iadd R0, 16
  mov [SP+5], R0
  call __function_define_region
  jmp .if_26_end
.if_26_else:
  mov R0, [BP-4]
  ieq R0, 2
  jf R0, .if_27_end
  mov R0, [BP-1]
  ieq R0, 121
  jf R0, .cond_else_3
  mov R0, 18
  jmp .cond_end_4
.cond_else_3:
  mov R0, 16
.cond_end_4:
  mov [BP-5], R0
  mov R0, 512
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP-3]
  mov R1, [BP-5]
  iadd R0, R1
  mov [SP+1], R0
  mov R0, [BP-2]
  iadd R0, 9
  mov [SP+2], R0
  mov R0, [BP-3]
  mov R1, [BP-5]
  iadd R0, R1
  mov [SP+3], R0
  mov R0, [BP-2]
  mov [SP+4], R0
  mov R0, [BP-3]
  mov R1, [BP-5]
  iadd R0, R1
  mov [SP+5], R0
  call __function_define_region
  mov R0, 1024
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP-3]
  iadd R0, 19
  mov [SP+1], R0
  mov R0, [BP-2]
  iadd R0, 9
  mov [SP+2], R0
  mov R0, [BP-3]
  iadd R0, 19
  mov [SP+3], R0
  mov R0, [BP-2]
  mov [SP+4], R0
  mov R0, [BP-3]
  iadd R0, 19
  mov [SP+5], R0
  call __function_define_region
.if_27_end:
.if_26_end:
.for_25_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_25_start
.for_25_end:
  mov R0, 20
  mov [SP], R0
  call __function_select_region
  call __function_v32term_region_min_x_s27
  mov [BP-2], R0
  call __function_v32term_region_min_y_s27
  mov [BP-3], R0
  mov R0, 768
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP-3]
  mov [SP+1], R0
  mov R0, [BP-2]
  iadd R0, 9
  mov [SP+2], R0
  mov R0, [BP-3]
  iadd R0, 15
  isub R0, 1
  mov [SP+3], R0
  mov R0, [BP-2]
  mov [SP+4], R0
  mov R0, [BP-3]
  mov [SP+5], R0
  call __function_define_region
  mov R0, 17
  mov [BP-1], R0
.for_28_start:
  mov R0, [BP-1]
  ile R0, 20
  jf R0, .for_28_end
  mov R0, [BP-1]
  mov [SP], R0
  call __function_select_region
  call __function_v32term_region_min_x_s27
  mov [BP-2], R0
  call __function_v32term_region_min_y_s27
  mov [BP-3], R0
  mov R0, 0
  mov [BP-4], R0
.for_29_start:
  mov R0, [BP-4]
  ilt R0, 2
  jf R0, .for_29_end
  mov R0, 769
  mov R1, [BP-1]
  isub R1, 17
  imul R1, 2
  iadd R0, R1
  mov R1, [BP-4]
  iadd R0, R1
  mov [SP], R0
  call __function_select_region
  mov R0, [BP-2]
  mov [SP], R0
  mov R0, [BP-3]
  mov R1, [BP-4]
  iadd R0, R1
  mov [SP+1], R0
  mov R0, [BP-2]
  iadd R0, 8
  isub R0, 1
  mov [SP+2], R0
  mov R0, [BP-3]
  mov R1, [BP-4]
  iadd R0, R1
  iadd R0, 15
  isub R0, 1
  mov [SP+3], R0
  mov R0, [BP-2]
  mov [SP+4], R0
  mov R0, [BP-3]
  mov R1, [BP-4]
  iadd R0, R1
  mov [SP+5], R0
  call __function_define_region
.for_29_continue:
  mov R0, [BP-4]
  mov R1, R0
  iadd R1, 1
  mov [BP-4], R1
  jmp .for_29_start
.for_29_end:
.for_28_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_28_start
.for_28_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_v32osk_draw_s27:
  push BP
  mov BP, SP
  isub SP, 10
  mov R0, 24576
  mov [BP-5], R0
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, 9
  mov [SP+2], R0
  mov R0, 42
  mov [SP+3], R0
  mov R0, [BP-5]
  mov [SP+4], R0
  call __function_v32term_box
  mov R0, [BP+4]
  ine R0, 0
  jf R0, .if_83_end
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 2
  mov [SP+1], R0
  mov R0, [BP+4]
  mov [SP+2], R0
  mov R0, 12288
  mov [SP+3], R0
  call __function_v32term_text
.if_83_end:
  mov R0, 0
  mov [BP-1], R0
.for_84_start:
  mov R0, [BP-1]
  ilt R0, 4
  jf R0, .for_84_end
  mov R0, [global_v32osk_shifted_s27]
  jf R0, .cond_else_8
  mov R0, global_v32osk_shift_s27
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  jmp .cond_end_9
.cond_else_8:
  mov R0, global_v32osk_plain_s27
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
.cond_end_9:
  mov [BP-4], R0
  mov R0, 0
  mov [BP-2], R0
.for_85_start:
  mov R0, [BP-2]
  ilt R0, 12
  jf R0, .for_85_end
  mov R0, 28672
  mov [BP-3], R0
  mov R0, [BP-1]
  mov R1, [global_v32osk_row_s27]
  ieq R0, R1
  jf R0, .if_86_end
  mov R0, [BP-2]
  mov R1, [global_v32osk_col_s27]
  ieq R0, R1
  jf R0, .if_86_end
  mov R0, 12544
  mov [BP-3], R0
.if_86_end:
  mov R0, [BP+2]
  iadd R0, 1
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 3
  mov R1, [BP-2]
  imul R1, 3
  iadd R0, R1
  mov [SP+1], R0
  mov R0, 32
  mov R1, [BP-3]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, [BP+2]
  iadd R0, 1
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 4
  mov R1, [BP-2]
  imul R1, 3
  iadd R0, R1
  mov [SP+1], R0
  mov R0, [BP-4]
  mov R1, [BP-2]
  iadd R0, R1
  mov R0, [R0]
  and R0, 255
  mov R1, [BP-3]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, [BP+2]
  iadd R0, 1
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 5
  mov R1, [BP-2]
  imul R1, 3
  iadd R0, R1
  mov [SP+1], R0
  mov R0, 32
  mov R1, [BP-3]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
.for_85_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_85_start
.for_85_end:
.for_84_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_84_start
.for_84_end:
  mov R0, [BP+2]
  iadd R0, 5
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 2
  mov [SP+1], R0
  mov R0, __literal_string_85
  mov [SP+2], R0
  mov R0, 32768
  mov [SP+3], R0
  call __function_v32term_text
  mov R0, [BP+2]
  iadd R0, 6
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 2
  mov [SP+1], R0
  mov R0, __literal_string_86
  mov [SP+2], R0
  mov R0, 32768
  mov [SP+3], R0
  call __function_v32term_text
  mov R0, [global_v32osk_shifted_s27]
  jf R0, .if_87_end
  mov R0, [BP+2]
  iadd R0, 6
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 2
  mov [SP+1], R0
  mov R0, __literal_string_87
  mov [SP+2], R0
  mov R0, 8448
  mov [SP+3], R0
  call __function_v32term_text
.if_87_end:
  mov R0, [BP+5]
  jf R0, .if_88_end
  mov R0, [BP+2]
  iadd R0, 6
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 16
  mov [SP+1], R0
  mov R0, __literal_string_88
  mov [SP+2], R0
  mov R0, 8448
  mov [SP+3], R0
  call __function_v32term_text
.if_88_end:
  mov R0, [BP+2]
  iadd R0, 7
  mov [SP], R0
  mov R0, [BP+3]
  iadd R0, 2
  mov [SP+1], R0
  mov R0, __literal_string_89
  mov [SP+2], R0
  mov R0, 45056
  mov [SP+3], R0
  call __function_v32term_text
.return:
  mov SP, BP
  pop BP
  ret

__function_v32_restart:
  push BP
  mov BP, SP
  mov SP, 0x003FFFFF
  mov BP, SP
  mov DR, 0
  mov SR, 0
  mov CR, 0x003FFF00
  sets
  jmp 0x20000000
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_clear:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 0
  mov [BP-1], R0
.for_22_start:
  mov R0, [BP-1]
  ilt R0, 1920
  jf R0, .for_22_end
  mov R0, 32
  mov R1, global_v32term_want
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_22_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_22_start
.for_22_end:
  call __function_v32term_dirty_all
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_set:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  ilt R0, 0
  jt R0, .skip_5
  mov R0, [BP+2]
  ige R0, 24
  jt R0, .skip_5
  mov R0, [BP+3]
  ilt R0, 0
  jt R0, .skip_5
  mov R0, [BP+3]
  ige R0, 80
  jf R0, .if_31_end
.skip_5:
  jmp .return
.if_31_end:
  mov R0, [BP+2]
  imul R0, 80
  mov R1, [BP+3]
  iadd R0, R1
  mov [BP-1], R0
  mov R0, global_v32term_want
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+4]
  ine R0, R1
  jf R0, .if_32_end
  mov R0, [BP+4]
  mov R1, global_v32term_want
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
  mov R0, [global_v32term_dirty]
  jt R0, .if_33_else
  mov R0, 1
  mov [global_v32term_dirty], R0
  mov R0, [BP-1]
  mov [global_v32term_dirty_first], R0
  mov R0, [BP-1]
  mov [global_v32term_dirty_last], R0
  jmp .if_33_end
.if_33_else:
  mov R0, [BP-1]
  mov R1, [global_v32term_dirty_first]
  ilt R0, R1
  jf R0, .if_34_end
  mov R0, [BP-1]
  mov [global_v32term_dirty_first], R0
.if_34_end:
  mov R0, [BP-1]
  mov R1, [global_v32term_dirty_last]
  igt R0, R1
  jf R0, .if_35_end
  mov R0, [BP-1]
  mov [global_v32term_dirty_last], R0
.if_35_end:
.if_33_end:
.if_32_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_redraw:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 0
  mov [BP-1], R0
.for_21_start:
  mov R0, [BP-1]
  ilt R0, 1920
  jf R0, .for_21_end
  mov R0, -1
  mov R1, global_v32term_shown
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_21_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_21_start
.for_21_end:
  call __function_v32term_dirty_all
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_dirty_all:
  push BP
  mov BP, SP
  mov R0, 1
  mov [global_v32term_dirty], R0
  mov R0, 0
  mov [global_v32term_dirty_first], R0
  mov R0, 1919
  mov [global_v32term_dirty_last], R0
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_dirty_range:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  ilt R0, 0
  jf R0, .if_14_end
  mov R0, 0
  mov [BP+2], R0
.if_14_end:
  mov R0, [BP+3]
  igt R0, 1919
  jf R0, .if_15_end
  mov R0, 1919
  mov [BP+3], R0
.if_15_end:
  mov R0, [BP+2]
  mov R1, [BP+3]
  igt R0, R1
  jf R0, .if_16_end
  jmp .return
.if_16_end:
  mov R0, [global_v32term_dirty]
  jt R0, .if_17_else
  mov R0, 1
  mov [global_v32term_dirty], R0
  mov R0, [BP+2]
  mov [global_v32term_dirty_first], R0
  mov R0, [BP+3]
  mov [global_v32term_dirty_last], R0
  jmp .if_17_end
.if_17_else:
  mov R0, [BP+2]
  mov R1, [global_v32term_dirty_first]
  ilt R0, R1
  jf R0, .if_18_end
  mov R0, [BP+2]
  mov [global_v32term_dirty_first], R0
.if_18_end:
  mov R0, [BP+3]
  mov R1, [global_v32term_dirty_last]
  igt R0, R1
  jf R0, .if_19_end
  mov R0, [BP+3]
  mov [global_v32term_dirty_last], R0
.if_19_end:
.if_17_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_text:
  push BP
  mov BP, SP
  isub SP, 3
.for_71_start:
  mov R0, [BP+4]
  mov R0, [R0]
  ine R0, 0
  jf R0, .for_71_end
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+4]
  mov R0, [R0]
  and R0, 255
  mov R1, [BP+5]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, [BP+4]
  mov R1, R0
  iadd R1, 1
  mov [BP+4], R1
  mov R0, [BP+3]
  mov R1, R0
  iadd R1, 1
  mov [BP+3], R1
.for_71_continue:
  jmp .for_71_start
.for_71_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_box:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+4]
  mov [SP+2], R0
  mov R0, [BP+5]
  mov [SP+3], R0
  mov R0, 32
  mov R1, [BP+6]
  or R0, R1
  mov [SP+4], R0
  call __function_v32term_fill
  mov R0, 1
  mov [BP-1], R0
.for_74_start:
  mov R0, [BP-1]
  mov R1, [BP+5]
  isub R1, 1
  ilt R0, R1
  jf R0, .for_74_end
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP+1], R0
  mov R0, 45
  mov R1, [BP+6]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, [BP+2]
  mov R1, [BP+4]
  iadd R0, R1
  isub R0, 1
  mov [SP], R0
  mov R0, [BP+3]
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP+1], R0
  mov R0, 45
  mov R1, [BP+6]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
.for_74_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_74_start
.for_74_end:
  mov R0, 1
  mov [BP-1], R0
.for_75_start:
  mov R0, [BP-1]
  mov R1, [BP+4]
  isub R1, 1
  ilt R0, R1
  jf R0, .for_75_end
  mov R0, [BP+2]
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, 124
  mov R1, [BP+6]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, [BP+2]
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  mov R0, [BP+3]
  mov R1, [BP+5]
  iadd R0, R1
  isub R0, 1
  mov [SP+1], R0
  mov R0, 124
  mov R1, [BP+6]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
.for_75_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_75_start
.for_75_end:
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, 43
  mov R1, [BP+6]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov R1, [BP+5]
  iadd R0, R1
  isub R0, 1
  mov [SP+1], R0
  mov R0, 43
  mov R1, [BP+6]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, [BP+2]
  mov R1, [BP+4]
  iadd R0, R1
  isub R0, 1
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, 43
  mov R1, [BP+6]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
  mov R0, [BP+2]
  mov R1, [BP+4]
  iadd R0, R1
  isub R0, 1
  mov [SP], R0
  mov R0, [BP+3]
  mov R1, [BP+5]
  iadd R0, R1
  isub R0, 1
  mov [SP+1], R0
  mov R0, 43
  mov R1, [BP+6]
  or R0, R1
  mov [SP+2], R0
  call __function_v32term_set
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_save:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 0
  mov [BP-1], R0
.for_76_start:
  mov R0, [BP-1]
  ilt R0, 1920
  jf R0, .for_76_end
  mov R0, global_v32term_want
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov R1, [BP+2]
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_76_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_76_start
.for_76_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_restore:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 0
  mov [BP-1], R0
.for_77_start:
  mov R0, [BP-1]
  ilt R0, 1920
  jf R0, .for_77_end
  mov R0, [BP+2]
  mov R1, [BP-1]
  iadd R0, R1
  mov R0, [R0]
  mov R1, global_v32term_want
  mov R2, [BP-1]
  iadd R1, R2
  mov [R1], R0
.for_77_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_77_start
.for_77_end:
  call __function_v32term_dirty_all
.return:
  mov SP, BP
  pop BP
  ret

__function_v32pad_poll:
  push BP
  mov BP, SP
  isub SP, 3
  call __function_v32term_frame
  mov R0, 0
  mov [SP], R0
  call __function_select_gamepad
  call __function_gamepad_left
  mov [BP-1], R0
  mov R0, 0
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_right
  mov [BP-1], R0
  mov R0, 1
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_up
  mov [BP-1], R0
  mov R0, 2
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_down
  mov [BP-1], R0
  mov R0, 3
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_button_a
  mov [BP-1], R0
  mov R0, 4
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_button_b
  mov [BP-1], R0
  mov R0, 5
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_button_x
  mov [BP-1], R0
  mov R0, 6
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_button_y
  mov [BP-1], R0
  mov R0, 7
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_button_l
  mov [BP-1], R0
  mov R0, 8
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_button_r
  mov [BP-1], R0
  mov R0, 9
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
  call __function_gamepad_button_start
  mov [BP-1], R0
  mov R0, 10
  mov [SP], R0
  mov R0, [BP-1]
  mov [SP+1], R0
  call __function_v32pad_update_s45
.return:
  mov SP, BP
  pop BP
  ret

__function_v32pad_hit:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, global_v32pad_state_s45
  mov R1, [BP+2]
  iadd R0, R1
  mov R0, [R0]
  mov [BP-1], R0
  mov R0, [BP-1]
  ieq R0, 1
  jf R0, .if_79_end
  mov R0, 1
  jmp .return
.if_79_end:
  mov R0, [BP+2]
  ile R0, 3
  jf R0, .if_80_end
  mov R0, [BP-1]
  igt R0, 18
  jf R0, .if_80_end
  mov R0, [BP-1]
  isub R0, 18
  imod R0, 5
  ieq R0, 0
  jf R0, .if_80_end
  mov R0, 1
  jmp .return
.if_80_end:
  mov R0, 0
.return:
  mov SP, BP
  pop BP
  ret

__function_v32pad_update_s45:
  push BP
  mov BP, SP
  mov R0, [BP+3]
  igt R0, 0
  jf R0, .if_78_else
  mov R0, global_v32pad_state_s45
  mov R1, [BP+2]
  iadd R0, R1
  mov R1, [R0]
  mov R2, R1
  iadd R2, 1
  mov [R0], R2
  mov R0, R1
  jmp .if_78_end
.if_78_else:
  mov R0, 0
  mov R1, global_v32pad_state_s45
  mov R2, [BP+2]
  iadd R1, R2
  mov [R1], R0
.if_78_end:
.return:
  mov SP, BP
  pop BP
  ret

__function_v32osk_getkey:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 0
  mov [SP], R0
  call __function_v32osk_getkey_titled
.return:
  mov SP, BP
  pop BP
  ret

__function_get_frame_counter:
  push BP
  mov BP, SP
  call __function_port_frames_s47
.return:
  mov SP, BP
  pop BP
  ret

__function_port_frames_s47:
  push BP
  mov BP, SP
  in R0, TIM_FrameCounter
.return:
  mov SP, BP
  pop BP
  ret

__function_get_time:
  push BP
  mov BP, SP
  call __function_port_time_s48
.return:
  mov SP, BP
  pop BP
  ret

__function_port_time_s48:
  push BP
  mov BP, SP
  in R0, TIM_CurrentTime
.return:
  mov SP, BP
  pop BP
  ret

__function_end_frame:
  push BP
  mov BP, SP
  wait
.return:
  mov SP, BP
  pop BP
  ret

__function___errno:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [global___threaded]
  jf R0, .if_1_end
  mov R0, 1
  mov [SP], R0
  call __function___v32_gettid
  mov [BP-1], R0
  igt R0, 0
  jf R0, .if_1_end
  mov R0, [BP-1]
  lea R0, [R0+8]
  jmp .return
.if_1_end:
  mov R0, global___errno_global
.return:
  mov SP, BP
  pop BP
  ret

__function_gate_call_s52:
  push BP
  mov BP, SP
  MOV R1, [BP+5]
  PUSH R1
  MOV R1, [BP+4]
  PUSH R1
  MOV R1, [BP+3]
  PUSH R1
  MOV R1, [BP+2]
  PUSH R1
  MOV R1, [4194241]
  CALL R1
  IADD SP, 4
.return:
  mov SP, BP
  pop BP
  ret

__function_gate_cell_s52:
  push BP
  mov BP, SP
  MOV R0, [4194241]
.return:
  mov SP, BP
  pop BP
  ret

__function_stack_pointer_s52:
  push BP
  mov BP, SP
  MOV R0, SP
.return:
  mov SP, BP
  pop BP
  ret

__function___v32_have_kernel:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [global_handler_s52]
  jf R0, .if_1_end
  mov R0, 1
  jmp .return
.if_1_end:
  call __function_gate_cell_s52
  mov [BP-1], R0
  mov R0, [BP-1]
  ieq R0, 0
  jt R0, .skip_0
  mov R0, [BP-1]
  ige R0, 1048576
  jf R0, .if_2_end
  mov R0, [BP-1]
  ilt R0, 1572864
  jf R0, .if_2_end
.skip_0:
  mov R0, 0
  jmp .return
.if_2_end:
  call __function_stack_pointer_s52
  mov [BP-2], R0
  mov R0, [BP-2]
  ige R0, 1048576
  jf R0, .and_end_1
  mov R0, [BP-2]
  ile R0, 1572864
.and_end_1:
.return:
  mov SP, BP
  pop BP
  ret

__function___v32_syscall:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [global_handler_s52]
  jf R0, .if_3_end
  mov R0, [global_handler_s52]
  mov R1, [BP+2]
  mov [SP], R1
  mov R1, [BP+3]
  mov [SP+1], R1
  mov R1, [BP+4]
  mov [SP+2], R1
  mov R1, [BP+5]
  mov [SP+3], R1
  call R0
  jmp .return
.if_3_end:
  call __function___v32_have_kernel
  jt R0, .if_4_end
  mov R0, -38
  jmp .return
.if_4_end:
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, [BP+3]
  mov [SP+1], R0
  mov R0, [BP+4]
  mov [SP+2], R0
  mov R0, [BP+5]
  mov [SP+3], R0
  call __function_gate_call_s52
.return:
  mov SP, BP
  pop BP
  ret

__function___v32_lock:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  call __function___cmpxchg
  mov [BP-1], R0
  mov R0, [BP-1]
  ine R0, 0
  jf R0, .if_2_end
  mov R0, [BP-1]
  ine R0, 2
  jf R0, .if_3_end
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  call __function___xchg
  mov [BP-1], R0
.if_3_end:
.for_4_start:
  mov R0, [BP-1]
  ine R0, 0
  jf R0, .for_4_end
  mov R0, 97
  mov [SP], R0
  mov R0, [BP+2]
  mov [SP+1], R0
  mov R0, 2
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function___v32_syscall
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, 2
  mov [SP+1], R0
  call __function___xchg
  mov [BP-1], R0
.for_4_continue:
  jmp .for_4_start
.for_4_end:
.if_2_end:
.return:
  mov SP, BP
  pop BP
  ret

__function___v32_unlock:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, 0
  mov [SP+1], R0
  call __function___xchg
  ieq R0, 2
  jf R0, .if_5_end
  mov R0, 98
  mov [SP], R0
  mov R0, [BP+2]
  mov [SP+1], R0
  mov R0, 1
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function___v32_syscall
.if_5_end:
.return:
  mov SP, BP
  pop BP
  ret

__function___v32_gettid:
  push BP
  mov BP, SP
  isub SP, 4
  mov R0, 96
  mov [SP], R0
  mov R0, [BP+2]
  mov [SP+1], R0
  mov R0, 0
  mov [SP+2], R0
  mov R0, 0
  mov [SP+3], R0
  call __function___v32_syscall
.return:
  mov SP, BP
  pop BP
  ret

__function___v32_signbit:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov [SP], R0
  call __function_bits_of_s57
  shl R0, -31
.return:
  mov SP, BP
  pop BP
  ret

__function_isnan:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov [SP], R0
  call __function_bits_of_s57
  mov [BP-1], R0
  mov R0, [BP-1]
  and R0, 2139095040
  xor R0, 0x80000000
  ieq R0, -8388608
  jf R0, .and_end_0
  mov R0, [BP-1]
  and R0, 8388607
  cib R0
.and_end_0:
.return:
  mov SP, BP
  pop BP
  ret

__function_isinf:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov [SP], R0
  call __function_bits_of_s57
  mov [BP-1], R0
  mov R0, [BP-1]
  and R0, 2147483647
  xor R0, 0x80000000
  ieq R0, -8388608
.return:
  mov SP, BP
  pop BP
  ret

__function_atan2:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov R1, 0x00000000
  feq R0, R1
  jf R0, .if_48_end
  mov R0, [BP+3]
  mov R1, 0x00000000
  feq R0, R1
  jf R0, .if_48_end
  mov R0, [BP+3]
  mov [SP], R0
  call __function___v32_signbit
  jf R0, .cond_else_34
  mov R0, 0x40490FDB
  mov [SP], R0
  mov R0, [BP+2]
  mov [SP+1], R0
  call __function_copysign
  jmp .cond_end_35
.cond_else_34:
  mov R0, [BP+2]
.cond_end_35:
  jmp .return
.if_48_end:
  mov R0, [BP+3]
  mov [SP], R0
  call __function_isnan
  jt R0, .skip_36
  mov R0, [BP+2]
  mov [SP], R0
  call __function_isnan
  jf R0, .if_49_end
.skip_36:
  call __function_nan_value_s57
  jmp .return
.if_49_end:
  mov R0, [BP+2]
  mov R1, [BP+3]
  atan2 R0, R1
.return:
  mov SP, BP
  pop BP
  ret

__function_cos:
  push BP
  mov BP, SP
  isub SP, 6
  mov R0, [BP+2]
  mov [SP], R0
  call __function_isnan
  jf R0, .if_36_end
  mov R0, [BP+2]
  jmp .return
.if_36_end:
  mov R0, [BP+2]
  mov [SP], R0
  call __function_isinf
  jf R0, .if_37_end
  mov R0, 33
  mov [BP-5], R0
  call __function___errno
  mov R1, R0
  mov R0, [BP-5]
  mov [R1], R0
  call __function_nan_value_s57
  jmp .return
.if_37_end:
  mov R0, [BP+2]
  mov [SP], R0
  call __function_fabs
  mov [BP-1], R0
  mov R0, [BP-1]
  mov R1, 0x47473800
  fge R0, R1
  jf R0, .if_38_end
  mov R0, [BP-1]
  mov R1, 0x3FC90FDB
  fadd R0, R1
  mov [SP], R0
  call __function_sin
  jmp .return
.if_38_end:
  mov R0, [BP-1]
  mov R1, 0x3F22F983
  fmul R0, R1
  mov R1, 0x3F000000
  fadd R0, R1
  mov [SP], R0
  call __function_floor
  mov [BP-2], R0
  mov R0, [BP-1]
  mov R1, [BP-2]
  mov R2, 0x3FC90000
  fmul R1, R2
  fsub R0, R1
  mov R1, [BP-2]
  mov R2, 0x39FD0000
  fmul R1, R2
  fsub R0, R1
  mov R1, [BP-2]
  mov R2, 0x35AA0000
  fmul R1, R2
  fsub R0, R1
  mov R1, [BP-2]
  mov R2, 0x30885A30
  fmul R1, R2
  fsub R0, R1
  mov [BP-3], R0
  mov R0, [BP-2]
  cfi R0
  and R0, 3
  mov [BP-4], R0
  mov R0, [BP-4]
  ieq R0, 0
  jf R0, .if_39_end
  mov R0, [BP-3]
  mov [SP], R0
  call __function_cos_small_s57
  jmp .return
.if_39_end:
  mov R0, [BP-4]
  ieq R0, 1
  jf R0, .if_40_end
  mov R0, [BP-3]
  mov [SP], R0
  call __function_sin
  xor R0, 0x80000000
  jmp .return
.if_40_end:
  mov R0, [BP-4]
  ieq R0, 2
  jf R0, .if_41_end
  mov R0, [BP-3]
  mov [SP], R0
  call __function_cos_small_s57
  xor R0, 0x80000000
  jmp .return
.if_41_end:
  mov R0, [BP-3]
  mov [SP], R0
  call __function_sin
.return:
  mov SP, BP
  pop BP
  ret

__function_sin:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov [SP], R0
  call __function_isinf
  jf R0, .if_35_end
  mov R0, 33
  mov [BP-1], R0
  call __function___errno
  mov R1, R0
  mov R0, [BP-1]
  mov [R1], R0
  call __function_nan_value_s57
  jmp .return
.if_35_end:
  mov R0, [BP+2]
  sin R0
.return:
  mov SP, BP
  pop BP
  ret

__function_fabs:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov [SP], R0
  call __function_bits_of_s57
  and R0, 2147483647
  mov [BP-1], R0
  mov R0, [BP-1]
  mov [SP], R0
  call __function_make_float_s57
.return:
  mov SP, BP
  pop BP
  ret

__function_copysign:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov [SP], R0
  call __function_bits_of_s57
  and R0, 2147483647
  mov [BP-1], R0
  mov R1, [BP+3]
  mov [SP], R1
  call __function_bits_of_s57
  mov R1, R0
  mov R0, [BP-1]
  and R1, 0x80000000
  or R0, R1
  mov [BP-1], R0
  mov R0, [BP-1]
  mov [SP], R0
  call __function_make_float_s57
.return:
  mov SP, BP
  pop BP
  ret

__function_make_float_s57:
  push BP
  mov BP, SP
  mov R0, [BP+2]
.return:
  mov SP, BP
  pop BP
  ret

__function_bits_of_s57:
  push BP
  mov BP, SP
  mov R0, [BP+2]
.return:
  mov SP, BP
  pop BP
  ret

__function_nan_value_s57:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, 2143289344
  mov [SP], R0
  call __function_make_float_s57
.return:
  mov SP, BP
  pop BP
  ret

__function_cos_small_s57:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, 0x3FC90FDB
  mov [BP-1], R0
  mov R1, [BP+2]
  mov [SP], R1
  call __function_fabs
  mov R1, R0
  mov R0, [BP-1]
  fsub R0, R1
  mov R1, 0xB33BBD2E
  fadd R0, R1
  mov [BP-1], R0
  mov R0, [BP-1]
  mov [SP], R0
  call __function_sin
.return:
  mov SP, BP
  pop BP
  ret

__function_atan:
  push BP
  mov BP, SP
  isub SP, 2
  mov R0, [BP+2]
  mov [SP], R0
  call __function_isnan
  jf R0, .if_50_end
  mov R0, [BP+2]
  jmp .return
.if_50_end:
  mov R0, [BP+2]
  mov [SP], R0
  mov R0, 0x3F800000
  mov [SP+1], R0
  call __function_atan2
.return:
  mov SP, BP
  pop BP
  ret

__function_floor:
  push BP
  mov BP, SP
  mov R0, [BP+2]
  flr R0
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_frame:
  push BP
  mov BP, SP
  call __function_v32term_flush
  call __function_end_frame
.return:
  mov SP, BP
  pop BP
  ret

__function_v32term_fill:
  push BP
  mov BP, SP
  isub SP, 5
  mov R0, 0
  mov [BP-1], R0
.for_72_start:
  mov R0, [BP-1]
  mov R1, [BP+4]
  ilt R0, R1
  jf R0, .for_72_end
  mov R0, 0
  mov [BP-2], R0
.for_73_start:
  mov R0, [BP-2]
  mov R1, [BP+5]
  ilt R0, R1
  jf R0, .for_73_end
  mov R0, [BP+2]
  mov R1, [BP-1]
  iadd R0, R1
  mov [SP], R0
  mov R0, [BP+3]
  mov R1, [BP-2]
  iadd R0, R1
  mov [SP+1], R0
  mov R0, [BP+6]
  mov [SP+2], R0
  call __function_v32term_set
.for_73_continue:
  mov R0, [BP-2]
  mov R1, R0
  iadd R1, 1
  mov [BP-2], R1
  jmp .for_73_start
.for_73_end:
.for_72_continue:
  mov R0, [BP-1]
  mov R1, R0
  iadd R1, 1
  mov [BP-1], R1
  jmp .for_72_start
.for_72_end:
.return:
  mov SP, BP
  pop BP
  ret

__function___cmpxchg:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov R0, [R0]
  mov [BP-1], R0
  mov R0, [BP-1]
  mov R1, [BP+3]
  ieq R0, R1
  jf R0, .if_1_end
  mov R0, [BP+4]
  mov R1, [BP+2]
  mov [R1], R0
.if_1_end:
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__function___xchg:
  push BP
  mov BP, SP
  isub SP, 1
  mov R0, [BP+2]
  mov R0, [R0]
  mov [BP-1], R0
  mov R0, [BP+3]
  mov R1, [BP+2]
  mov [R1], R0
  mov R0, [BP-1]
.return:
  mov SP, BP
  pop BP
  ret

__v32cc_udivmod:
  mov R2, R1
  ilt R2, 0
  jt R2, __v32cc_ud_big
  mov R2, R0
  ilt R2, 0
  jt R2, __v32cc_ud_abig
  mov R2, R0
  idiv R0, R1
  imod R2, R1
  mov R1, R2
  ret
__v32cc_ud_big:
  mov R2, R0
  xor R2, 0x80000000
  mov R3, R1
  xor R3, 0x80000000
  ige R2, R3
  jt R2, __v32cc_ud_big1
  mov R1, R0
  mov R0, 0
  ret
__v32cc_ud_big1:
  isub R0, R1
  mov R1, R0
  mov R0, 1
  ret
__v32cc_ud_abig:
  mov R2, R0
  shl R2, -1
  idiv R2, R1
  shl R2, 1
  mov R3, R2
  imul R3, R1
  mov R4, R0
  isub R4, R3
  mov R5, R4
  xor R5, 0x80000000
  mov R3, R1
  xor R3, 0x80000000
  ige R5, R3
  jf R5, __v32cc_ud_done
  iadd R2, 1
  isub R4, R1
__v32cc_ud_done:
  mov R0, R2
  mov R1, R4
  ret

; read-only data
__init_global_v32term_palette:
  integer 0xFFC8C8C8, 0xFF4040F0, 0xFF40D040, 0xFF40E0F0, 0xFFF09050, 0xFFE060E0, 0xFFE0D040, 0xFFFFFFFF
  integer 0xFF909090, 0xFF2090F8, 0xFF3070B0, 0xFF606060, 0xFF308830, 0xFFC8C8C8, 0xFFC8C8C8, 0xFFC8C8C8
__literal_string_0:
  string ""
__literal_string_1:
  string "Would you like to play again?"
__literal_string_2:
  string "y"
__literal_string_3:
  string "n"
__literal_string_4:
  string "....ee/...eee/..eee./..eee./..eee./...eee/....ee"
__literal_string_5:
  string "ee..../eee.../.eee../.eee../.eee../eee.../ee...."
__literal_string_6:
  string "..eeeee../.eeeeeee./eeeeeeeee/ee.....ee"
__literal_string_7:
  string "ee.....ee/eeeeeeeee/.eeeeeee./..eeeee.."
__literal_string_8:
  string "/"
__literal_string_9:
  string "e"
__literal_string_10:
  string "Q B a s i c    G O R I L L A S"
__literal_string_11:
  string "Copyright (C) IBM Corporation 1991"
__literal_string_12:
  string "Your mission is to hit your opponent with the exploding"
__literal_string_13:
  string "banana by varying the angle and power of your throw, taking"
__literal_string_14:
  string "into account wind speed, gravity, and the city skyline."
__literal_string_15:
  string "The wind speed is shown by a directional arrow at the bottom"
__literal_string_16:
  string "of the playing field, its length relative to its strength."
__literal_string_17:
  string "Press any key to continue"
__literal_string_18:
  string "MBT160O1L8CDEDCDL4ECC"
__literal_string_19:
  string "*    *    *    *    *    *    *    *    *    *    *    *    *    *    *    *    *    "
__literal_string_20:
  string "*"
__literal_string_21:
  string " "
__literal_string_22:
  string "Name of Player 1 (Default = 'Player 1'): "
__literal_string_23:
  string "s"
__literal_string_24:
  string "Player 1"
__literal_string_25:
  string "Name of Player 2 (Default = 'Player 2'): "
__literal_string_26:
  string "Player 2"
__literal_string_27:
  string "Play to how many total points (Default = 3)"
__literal_string_28:
  string "Gravity in Meters/Sec (Earth = 9.8)"
__literal_string_29:
  string "--------------"
__literal_string_30:
  string "V = View Intro"
__literal_string_31:
  string "P = Play Game"
__literal_string_32:
  string "Your Choice?"
__literal_string_33:
  string "V"
__literal_string_34:
  string "Q B A S I C   G O R I L L A S"
__literal_string_35:
  string "             STARRING:               "
__literal_string_36:
  string " AND "
__literal_string_37:
  string "t120o1l16b9n0baan0bn0bn0baaan0b9n0baan0b"
__literal_string_38:
  string "o2l16e-9n0e-d-d-n0e-n0e-n0e-d-d-d-n0e-9n0e-d-d-n0e-"
__literal_string_39:
  string "o2l16g-9n0g-een0g-n0g-n0g-eeen0g-9n0g-een0g-"
__literal_string_40:
  string "o2l16b9n0baan0g-n0g-n0g-eeen0o1b9n0baan0b"
__literal_string_41:
  string "T160O0L32EFGEFDC"
__literal_string_42:
  string ">Score<"
__literal_string_43:
  string "GAME OVER!"
__literal_string_44:
  string "Score:"
__literal_string_45:
  string "Angle:"
__literal_string_46:
  string "Velocity:"
__literal_string_47:
  string "    "
__literal_string_48:
  string "0"
__literal_string_49:
  string "9"
__literal_string_50:
  string "."
__literal_string_51:
  string "MBo0L32A-L64CL16BL64A+"
__literal_string_52:
  string "MBO0L32EFGEFDC"
__literal_string_53:
  string "MBO0L16EFGEFDC"
__literal_string_54:
  string "MFO0L32EFGEFDC"
__literal_string_55:
  string "Syntax error"
__literal_string_56:
  string "RETURN without GOSUB"
__literal_string_57:
  string "Out of DATA"
__literal_string_58:
  string "Illegal function call"
__literal_string_59:
  string "Overflow"
__literal_string_60:
  string "Out of memory"
__literal_string_61:
  string "Subscript out of range"
__literal_string_62:
  string "Division by zero"
__literal_string_63:
  string "Type mismatch"
__literal_string_64:
  string "Out of string space"
__literal_string_65:
  string "Out of stack space"
__literal_string_66:
  string "Bad file name"
__literal_string_67:
  string "File not found"
__literal_string_68:
  string "Bad file mode"
__literal_string_69:
  string "File already open"
__literal_string_70:
  string "Disk full"
__literal_string_71:
  string "Input past end of file"
__literal_string_72:
  string "Device unavailable"
__literal_string_73:
  string "Permission denied"
__literal_string_74:
  string "Run-time error"
__const_bas_cga_s0:
  integer 0xFF000000, 0xFFAA0000, 0xFF00AA00, 0xFFAAAA00, 0xFF0000AA, 0xFFAA00AA, 0xFF0055AA, 0xFFAAAAAA
  integer 0xFF555555, 0xFFFF5555, 0xFF55FF55, 0xFFFFFF55, 0xFF5555FF, 0xFFFF55FF, 0xFF55FFFF, 0xFFFFFFFF
__const_map_0_s0:
  integer 0x0000014B, 0x0000014D, 0x00000148, 0x00000150, 0x0000000D, 0x0000000D, 0x0000001B, 0x00000020
  integer 0x00000000, 0x00000000, 0x00000000
__literal_string_75:
  string "? "
__literal_string_76:
  string "Redo from start"
__const_snd_oct0_s0:
  integer 0x4202D014, 0x420A9759, 0x4212D518, 0x421B9048, 0x4224D048, 0x422E9D2F, 0x4238FF48, 0x4243FF63
  integer 0x424FA704, 0x425C0000, 0x426914FE, 0x4276F10D
__literal_string_77:
  string "1234567890-="
__literal_string_78:
  string "qwertyuiop[]"
__literal_string_79:
  integer 97, 115, 100, 102, 103, 104, 106, 107, 108, 59, 39, 92
  integer 0
__literal_string_80:
  string "zxcvbnm,./`*"
__literal_string_81:
  string "!@#$%^&*()_+"
__literal_string_82:
  string "QWERTYUIOP{}"
__literal_string_83:
  integer 65, 83, 68, 70, 71, 72, 74, 75, 76, 58, 34, 124
  integer 0
__literal_string_84:
  string "ZXCVBNM<>?~*"
__literal_string_85:
  string "A type  B Esc  X Bksp  Y Space"
__literal_string_86:
  string "L Shift       R Ctrl   START Enter"
__literal_string_87:
  string "L Shift"
__literal_string_88:
  string "R Ctrl"
__literal_string_89:
  string "(* in the last row is the list key)"
__literal_string_90:
  integer 10, 91, 80, 114, 101, 115, 115, 32, 83, 84, 65, 82
  integer 84, 93, 0
