Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644328;
	b=knpPebM6oud/MzzUM1FdI4DjnREhHX5/Ru9yaynQw9/LcHCwE9s6+gciybJiODYpSrwJ
	 3AW7yrTX/OxtZqckTQyVMLDUOgnyPTp1/jsnVkUMiHA2dt+fnrRso/MRbd4qOO1T1jRdD
	 V/0tTyerZyhYZVi/7WzyOC1kth1EuJVllcY9jj4HaFLq+rJrFS3qDVOW5dy77xZqPS03x
	 +iIy2HuErRAZ2RbGQAPfI3x3zs4uoT6MXqy1Y2vvzq2uXeuJY9YJTh92Qfgz7Z26yLLCl
	 hwU2D06kf1M7ihX18w2VVjUAS00gwK4ezc4BtdW7uVjrIpDsZz5MKKgGdG86wowQ0zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=e3lQEOjFX02ceeMGWusbnGsupRk8OhCpwg1OTuEXV1w=;
	b=eUO3oefYU4lCSN+BZWRs6tDAN7pnv7ZFXFG/gy7e3HkBgywciEp955VB5DGiy0HWW+DE
	 PUohEDQfwFggg8JsmiV/Hvyx8fkBqs2CivqOaA9ccxvhmsQ6RpCkglRkLlKL5pgB0Aitg
	 Y6x5sZZ3Ja8p3Pzv0tSVCtWtS6c/iIKfHUnvQ/n3IDL9ZU0EmgMPVlMzY90TVCBA0nGot
	 7OcBSCxZE09C9SRavLH5ZVRjq8mYNx6OGIL0VWKHrg3UHvqfpPCQTDCQ3pXHIjvciyDEu
	 dT1/VEOO/zxInLouVc3JuamFh++LclVgLWUe8FM+0pToYbbprUb1lbNM7tIc19M5M5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PZVhYkHS;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD299606A31F
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 15:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD299606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PZVhYkHS
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-926551e1f83so106071876d6.1
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 07:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798644327; x=1799249127; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3lQEOjFX02ceeMGWusbnGsupRk8OhCpwg1OTuEXV1w=;
        b=PZVhYkHScezw10KfEWW8Seo1dteXg2+OLh16L9od2KY6e14jtYOJcmJfR5YEPTvgHj
         4+QkXyeP6FfmkeAW+VR6VpCno6PoPy1ShfQPjtdwG4akCOZWczkJxyUVDCtATdep8Q6i
         gDbWyNF00rwbm+HfXrxgL/lXJFM3xnGfgOGLlJuFsXRzC0WZVvCmTi8ALlHXbI6as5Y8
         oNHXj9a6UZO4Ot12FXlvDIAtU2n0qpm9O5my5qrTmG+Lu2elgDOu2DsJTFbNKnbe7mQ8
         8CYDrxjd+9ncAsUHwN/pD+MKKXleZi8nmaT9KE9q302secZAGjHuYqu2vohmar/hDWT1
         sR0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644327; x=1799249127;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3lQEOjFX02ceeMGWusbnGsupRk8OhCpwg1OTuEXV1w=;
        b=ebqZr7dCjJxmuJLgERQyovQ3zhyH58tOMyyv+SzG09x2wnoYso85QhHOo/Oea2pPdi
         xLH72PTdW12jc8l27VTzgSuwnNKabSS1ZvmFTUY386xxlMVIRDmlSBfFBOwovkpUxCDJ
         VpFu0CMVn9z9oIqqxcW1xmvk7+rGdFX59BqFbbrzG6N6HkCYAx2in0vyxvdaCCvLu2Ff
         1ZUdRTlsNANRkla6yZbw17lYhFp0mfPBIxp44KrB7e/XLEaUcoweWFgUC8FMtWcn+vuz
         lIcv8sLBqpHf+k6J0SzlCwCEksqQTBVirWZuvmloB0uBkV7tkPGprcIhfi5XWymAHVOT
         Pztw==
X-Forwarded-Encrypted: i=1; AL+hErHOxbzubEUFktPnOfNrAH1PJNbgw/XX04+cZxk660rJcJHxVtJ+O8rX1O5cdO4TnvZnHm1yOUGWgNNT@vger.kernel.org
X-Gm-Message-State: AB4q+uEzXRFFZI3sn1h/fE7sJrR7G9YfJTxCaqAYWykr2zr8LsGnz2D3
	+ORf7SawY9a3S+yWbRcEZNkKR5SoSbxk8GqM5XNMSAnNXPAguR8/LFXLOfyA/uPIzy7K0UFmYNT
	X4HWnZ31dXg==
X-Received: from qvar17-n2.prod.google.com ([2002:a0c:f151:0:20b0:923:d2aa:6b3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4485:b0:924:3d1d:7da0
 with SMTP id 6a1803df08f44-9249fe40d74mr450102396d6.28.1798644326437; Wed, 30
 Dec 2026 07:25:26 -0800 (PST)
Date: Wed, 30 Dec 2026 10:25:25 -0500
In-Reply-To: <20261221180749.3849350-1-zhenwenliang@google.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221180749.3849350-1-zhenwenliang@google.com>
Message-ID: <willemb.2ffe834fe93cc@google.com>
Subject: Re: [PATCH net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
From: Willem de Bruijn <willemb@google.com>
To: Zhenwen Liang <zhenwenliang@google.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Warren Briggs <wbriggs@cellusys.com>
Content-Type: text/plain; charset="utf-8"

Zhenwen Liang wrote:
> sctp_assoc_update() copies peer.auth_capable from the restarting peer
> before anything that can fail, but sets up the association key last.
> If sctp_auth_asoc_init_active_key() then fails, the association claims
> AUTH without an shkey, and the ABORT that sctp_sf_do_assoc_update()
> sends for the failure calls sctp_auth_shkey_hold(NULL) in softirq.
> 
> Set auth_capable only together with the key and clear it on failure.
> 
> Reproduced on next-20261210: a peer restart with AUTH (ABORT in its
> chunk list) and failslab on the key allocation give a NULL dereference
> and panic on the first attempt. With this patch and KASAN, three
> injected failures, the teardown and a new association are clean.
> 
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
> 
> Fixes: 5ee8aa689780 ("sctp: handle errors when updating asoc")
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Please respond to or revise based on the Sashiko findings.

pw-bot: cr
