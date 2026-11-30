Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055745;
	b=tbfTEI0HqyZRABBx6Ue6vzyKWbaAdMeDO2rcdHdbkiIstowBZ2Ts3PHryV0q/t+iEW8F
	 X30zDZucgVG+7G8v5bbU9oKymlKGoe3Og/Q//HIRdJd5KcqMGPh9HcFFkkJXGlH3JaxxC
	 977tv7lnpiAx3hPibVgvY7NIrnOMf5UxUC5q7GTDYKqwpkAz9pjwHtAZbyPSomccuCzeA
	 hQ/FgD8lN9AM5bLnYV8difK0ZHPwq+9EcDKiQcuhJNUZV4vd3Kr4MR53eN0JIk3tlwnHL
	 sT0dD5ZM8ARKROxgpmlrqRZMTF+cDMa1CR6BFEtwxmePplMC8W5jHtckUBmWsbldrEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YQo7cZZ5YrtXNQdhbb60S9DVVOyMBc+OD8EmbWpFCqM=;
	b=KuqlB0Fg57ib3rqbkXdA7tjdo7bHQNH+tXM0cXGCU9iVrFUtBhVutg/d03EFJNz67IHK
	 6+8fIxlzIfosXJ1fynBHmkzvFQQhcsZROLN5nzgr4lkDUHSVeke4b05vb7oU+kC3zp7Dq
	 dyDDx7Joq/wg1LN3KTiCgYUL/enoyagUI2jgMv7p9uz/ptcNOl+HxYAfU4545fTg8riYc
	 NDsgzNLxLBlqdhtqMR5/VBRY/6WGNZqHWsKpJZfMuaJIfYu1rWU3szZrH81utIuPUlU2w
	 5TFhP/d12qI6UgEW3ffXIikoh4UBnCNEr84mE5OThXeZ8aa1jUlmelZWj+d1Ie2NHFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6FsakOH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D4A606A320
	for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 16:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D4A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6FsakOH
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so7522194b3a.2
        for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 08:22:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055744; cv=none;
        d=google.com; s=arc-20260327;
        b=GxmfsyMlXJhjaG4lZcjufi6bEQvruwHXa59PBISC0OxL+uSPr1OSlIHlF2BoYoKZA4
         AffejrEEhlXAsqeTG+aU6WFuE3ZMtZnbZLuYkN5JHPU92bWIl3XB8ZV875atYFrEhVo7
         7qniKlE0iXwdBbrgZTKsCkE75u0Cql9C++Rxlw0NxsVgFmm2ltNdzIax0DyYUKFuHNSm
         VCzcCIqpvCirH4h2JXWWrVIXsggUMAlUY54QzJKZA1jtx3UzQnmV/GFpxUPlXsOehyEt
         wzybp5sEjk++hN5DrJpt5QTH7igZq0AXT0Q/qylRvTFa2FLboVqR9ZMmPm/oJmhfmEMk
         nBtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YQo7cZZ5YrtXNQdhbb60S9DVVOyMBc+OD8EmbWpFCqM=;
        fh=qY8hG2qZ1HueKmSk6AymoSyphTyTQnkSQWPnUf+B8mA=;
        b=tD5+pVNhgBiWxEigzCjCQ9DrjcI6DSNmE4B8Udp67GEPN/ZlbVnyC3Q77h8hrY4fBM
         e5x4tapg3ezXnYYGYTfMmdoweLDJRtmu59Sil4eIfA0kUEZxe0iRMB+Hi7OIMKnRYe/Z
         vnv24BIECJDomwEjO8N+GjC7bIegfRdQ4iuPeHCVp/NOy/xjiJsEyTuwv2mZWKSkC/up
         J66dfH3IhG9yqYz1GUpfb78zJNLgKFgnKU7Aemy3u4xdOprcnch0pxHC058Wp2EWl5ru
         lkkz83w20iukfAhIjY5CTSBpP5bng1NWdxRCi+5VnJTMgmJWSvwUSSOI0wP6HEeCSqTJ
         6bzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055744; x=1796660544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQo7cZZ5YrtXNQdhbb60S9DVVOyMBc+OD8EmbWpFCqM=;
        b=S6FsakOH6T4Nkug3pebR6PAEeXqtoVLI5RIDjXH9Vp0VrKR1DI17KFWj1PY0q40JM4
         ZyHnv2XML9cpsNY1HqoEWUflubNLfHfLc98da3ZcNy4VgdDipITr3xvE6r5HSIhGoLKF
         dSS5RenAFooG2E4FnGMNmnkQo0Z73UpMiGCAyzeYt2/Cs9tWW+MN6ztOw53yuzE6xRW0
         hsluRal8FI+IvIv0v3ECXHrIFT/89kbP1qyOaQa0/s8OEN1yMmmSZe02sQjEfKAvMFq3
         18hJcetL7F+rmC4kolrBRAVSzmbAwMd1BNr+l02Qvy4MD2jLZLX2tkG6dS0hJ+iHAJEZ
         tTQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055744; x=1796660544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQo7cZZ5YrtXNQdhbb60S9DVVOyMBc+OD8EmbWpFCqM=;
        b=B+vsu3wMVSNPoCnvDPZgLoSe5KmgS4x+wWGpbXKw27Vu8XMA65VyGO2l0OYPbS9x6f
         kb8eMe2vFgXHBeZBJBbB5rX986gemeJIAoMPijERziodClC2I9a+TDLI3/lHKm5Y/pDK
         SOm1gj2UljOmmc2PTe2aUrUG6orKQjnOqmxFzLaEwAFg3SE6JhD93kMVivHWZJPawQd4
         841ni8R5++HU7PpVL8G4TU+NvmmgJAJekPyuH1dK5RUGXE9FDGMebRrg8Zf9XUlT1ii6
         01kqcMLBoDhyEJGW5Z8keH6b+URhi2KaV/pPH1xkmM+qhYEL3a7y193twVUdSSLeT2GF
         sxxg==
X-Forwarded-Encrypted: i=1; AL+hErENix9CPMXrlarLXXwlGp++3Sp/cbEARjyld/1I33PR59Cd/pCCEA+dD0Tln49DJ35aNUuShT314N17@vger.kernel.org
X-Gm-Message-State: APuU4Z9p5GBf8QNzc7m6mQh0wqfV/WGvtpal9h+JV6rHbIa5JldZCeBb
	7uWkSCGngx/59Q8rmhw8RTIMTCH+GOciHPoJcrnJ/3z9qjbbYZJzZxrhDiHfBl+XZGXUWe0FdKa
	gJMYkLWSY/w6GqltvFJprx3qJCR86UGQ=
X-Gm-Gg: AZFdTZc18RvH6N2sm1i6DcYzLhwY23B9hn2pR3jHPXCp0969CW47isvM6dKAjQS0cMd
	K6QK+7odi00WnU0/eOezeq2wSD8CqN+tDjyh/nRgnRky18IAlVKftwnWdIjcD6H2y4h8+MXp6ih
	kyNRhFOU7UAU+JPNnSqoThgOkBrCGh8fwBo8aicL9Jg0r+w3o3DVCMN3Pv/3hT9ol9d1Xrt/mam
	g6aWP+MCOADvHUpB1vVqJIjaR7fp34iMbRzjS/bX6ujr7NUVzH7Gvbub8u900jgG+nvHNxHZ77q
	XQlgUxzIeWoOXyiq8ZoqPSC8Z02AVXd5PBLWWO3ARmjxOmFfnhlgfknoBHarVMw5zStGp+iaR2P
	6Ys7FhSgFjGr5HQlRp4ryNaBsSL6Gp0YfJhXT+zE6Y0Pc0sJ74orNhbCjaHqnM1KTCu1rUvCeij
	R0iLXZJ3sIheTq+AtI1AmlSHkkbaaDKXS5prgOmNpyxOmGsLwaAhZsaD81bb3SCC04gB7m5u/lK
	a3kc39bi9z5+5nWHyw=
X-Received: by 2002:a05:6a20:6a08:b0:3f8:f0b1:e7bd with SMTP id
 adf61e73a8af0-4014d457995mr38503413637.39.1796055743933; Mon, 30 Nov 2026
 08:22:23 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127033534.175-1-sunyiqi2@huawei.com> <179583702392.3135.14690679679244034273@kernel.org>
In-Reply-To: <179583702392.3135.14690679679244034273@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 11:22:11 -0500
X-Gm-Features: Aa3M54qG09VMUTWpDX6cOtZALXHw5fVvI9C35LJqqz2NQM9lesqnuRaU577uGUg
Message-ID: <CADvbK_dg8tBAQVX+n7kF4MF1gKUDFDahUpviPOZH4Q7czG2hqg@mail.gmail.com>
Subject: Re: [PATCH net] sctp: validate Cookie Preservative in the first pass
To: netdev-bot+sashiko@kernel.org
Cc: sunyiqi2@huawei.com, netdev@vger.kernel.org, linux-sctp@vger.kernel.org, 
	marcelo.leitner@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	trilobyte777@gmail.com, luoxiaoxing@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 10:37=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [Low] The lines added to sctp_verify_init() are badly indented.
>
> --
>
> sctp: validate Cookie Preservative in the first pass
>
> This commit adds a length check for the Cookie Preservative parameter to
> the first parameter walk in sctp_verify_init(). A mismatched length is
> reported through sctp_process_inv_paramlength(). The goal is to stop
> sctp_process_param() from reading past a short parameter, even when the
> second verification pass returns early.
>
> Link: https://lists.openwall.net/netdev/2026/07/29/316
>
> > diff --git a/net/sctp/sm_make_chunk.c b/net/sctp/sm_make_chunk.c
> > index ba0474c2a0bc8..01b1eea0222c4 100644
> > --- a/net/sctp/sm_make_chunk.c
> > +++ b/net/sctp/sm_make_chunk.c
> > @@ -2317,6 +2317,12 @@ int sctp_verify_init(struct net *net, const stru=
ct sctp_endpoint *ep,
> >               return sctp_process_inv_mandatory(asoc, chunk, errp);
> >
> >       sctp_walk_params(param, peer_init) {
> > +             /* Validate the length even if the second pass stops earl=
y. */
> > +             if (param.p->type =3D=3D SCTP_PARAM_COOKIE_PRESERVATIVE &=
&
> > +                     ntohs(param.p->length) !=3D sizeof(*param.life))
>
> [Severity: High]
>
> Other fixed-length parameters have the same problem. Does this patch
> cover them?
>
> This check only handles SCTP_PARAM_COOKIE_PRESERVATIVE. The length checks
> for SCTP_PARAM_ADAPTATION_LAYER_IND and SCTP_PARAM_SET_PRIMARY are still
> only in sctp_verify_param(), which runs in the second pass.
>
> As the commit message says, the second pass can stop early. An
> unrecognized parameter with action bits 00 or 01 makes
> sctp_process_unk_param() return SCTP_IERROR_ERROR:
>
> net/sctp/sm_make_chunk.c:sctp_process_unk_param() {
>     ...
>         case SCTP_PARAM_ACTION_DISCARD:
>                 retval =3D  SCTP_IERROR_ERROR;
>                 break;
>     ...
> }
>
> sctp_verify_init() then returns 1 before it checks any of the later
> parameters:
>
>                 case SCTP_IERROR_ERROR:
>                         return 1;
>
> Say a peer sends an INIT that has an unknown parameter (action 00 or 01)
> followed by a 4-byte ADAPTATION_LAYER_IND. This check in
> sctp_verify_param() is never reached:
>
>         case SCTP_PARAM_ADAPTATION_LAYER_IND:
>                 if (ntohs(param.p->length) !=3D sizeof(*param.aind)) {
>
> The path then continues:
>
> sctp_sf_do_5_1B_init()
>   sctp_verify_init()       returns 1 at the unknown parameter
>   sctp_process_init()      walks every parameter
>     sctp_process_param()
>       asoc->peer.adaptation_ind =3D ntohl(param.aind->adaptation_ind);
>
> This reads 4 bytes past the end of the parameter. sctp_pack_cookie() then
> copies the value into the State Cookie:
>
>         cookie->c.adaptation_ind =3D asoc->peer.adaptation_ind;
>
> The cookie is sent back to the peer in the INIT-ACK. Isn't that the same
> disclosure to the peer that the commit message describes?
>
> SET_PRIMARY (with asconf_enable set) seems to get past the checks the
> same way. For a parameter length of 4 to 7, this check in
> sctp_process_param() is computed in size_t and wraps:
>
>                 addr_param =3D param.v + sizeof(struct sctp_addip_param);
>                 if (ntohs(addr_param->p.length) >
>                     ntohs(param.p->length) - sizeof(struct sctp_addip_par=
am))
>                         break;
>
> The out-of-bounds addr_param is then read through addr_param->p and
> af->from_addr_param().
>
> Would one of these options work instead?
>
>   - validate every fixed-length parameter in the first pass
>   - have sctp_process_init() and sctp_process_param() check bounds
>     themselves
>   - have sctp_process_init() stop where the second verify pass stopped
>
> > +                             return sctp_process_inv_paramlength(asoc,=
 param.p,
> > +                                                                      =
                               chunk, errp);
>
> [Severity: Low]
>
> This isn't a bug, but the indentation of the added lines doesn't follow
> kernel coding style or match the rest of sctp_verify_init(). The conditio=
n
> continuation and the return are indented too far. Also, "chunk, errp);"
> doesn't line up with the open parenthesis. checkpatch will probably warn
> about this.
>
> > +
> >               if (param.p->type =3D=3D SCTP_PARAM_STATE_COOKIE)
> >                       has_cookie =3D true;
> >       }
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261127033534.175-1-sunyiqi2%40huawei.com

Please move the check ntohs(param.p->length) !=3D sizeof(*param.life) for
SCTP_PARAM_COOKIE_PRESERVATIVE to sctp_verify_param(), similar to
SCTP_PARAM_ADAPTATION_LAYER_IND.

Also fix the indentation of the new 'chunk, errp)' line.  and make sure it
will pass the check with ./scripts/checkpatch.pl

As for the second pass can return success before checking all parameters,
that is a pre-existing issue, and you may address it in sctp_process_init()
in a separate patch, something like:

1. In sctp_process_param(), return -1 for error, 0 for unrecognized
   parameter, 1 for successful process.

2. In sctp_process_init(), change to goto clean_up when
   sctp_process_param() returns -1, and check (param.p->type &
   SCTP_PARAM_ACTION_MASK) when it returns 0 and decides if it should break
   and skip the rest params to align with sctp_verify_init().

Thanks.

pw-bot: cr
