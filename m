Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512373;
	b=zDPiVcazeP0JPF9KIlm3LCW4MsUZFjwOP2yLETGNeqYJnPDeMHKEbJJ3AitUX2YB3wzf
	 qb87/9CRWHb+T68t14R4Wc0wbShKT7R0ckVmrJFf29DEKttibK9pSDMTkI6wyP8n71he2
	 4RP3Oi5e5+S1OZ2d0tF5RRWIYOB74CX33SQKUCHFraZ2NpeMLimM7e17/yCLq36ozLt0m
	 sELNuwXj9NRLVQ/k7b/ZK9LRukGxR27/bX6KYFvKHCCorFFQt5t+Fzg2zsN0PWQ7pqfW5
	 MwRK/gaYRFif8jlGTzthocIH5Ft3DYOg/oZn9hEkDdI8XJPC6TthdVeJbuTguVil2UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fGfO2Tq3zlg+Jz/4DlsiecruCA3I0AsIBbpMA6/dNrA=;
	b=gN942zQQ0VMgJKXTpy7s1xyx7xBQqOs75mrta68MzqcPVOCc8ewRkCX/IkxKZVGjgYVV
	 8yo+QSuyiCT5NMqo0RMeFADf1z3s9GyN53p7QSakParwkClid9KKZarxh3LyXfKs0b9xE
	 JxerDz8/4YezeVkTdEKrSVPIDF/ZBJQb6qVTzPydJ1R3VmJlAvIJZu3oySRMPGlEzp0D9
	 z+y8BAHlYeeGTf8QuT4g3qi2Awl4CoMHrQ3OjejmbuWObv+TvOCugiGegmL+PAIrE6dSw
	 rObd7Ih1zzOttFscSVPBAFFD8er8Xln2UnxZJAgOMofUw7L0Zkfx37Uf3cLYmH+qFNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUppDBtQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF690606A335
	for <linux-sctp@vger.kernel.org>; Tue, 29 Dec 2026 02:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF690606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUppDBtQ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5606ff21b94so84406391cf.0
        for <linux-sctp@vger.kernel.org>; Mon, 28 Dec 2026 18:46:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512372; cv=none;
        d=google.com; s=arc-20260327;
        b=bduNQAUuzb6lgJ9j3h4jBNnHX3mwbkuoZk2hMUVhKZJlM4f/UCmk20pwxTiP55ph8m
         ET5+k7Y7KeszmKXmjNO5ijE7QoWcv1h30pGnCJo+oBv8zWkS1ZavVYyM44JBcqeISYOk
         UIKzNYa8i9BPTBLfhEy+ffkmQ1sCfELXdYXmk2IaUmQHPSDN27E1bJcmrhkcHNE1rUc6
         PpcFk0KB/njy9/r5CilPfrdlcaRHppzPcIocCbwsfFJQlzqp3y2NeG9t63x+C/QypL88
         6QfxHMbaqdLSfIJpKHH7nP/XavOpgNOAsAhZYVe+TF3+RVFPCTfOUp/YJ1x4QSYZjpU5
         3LhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fGfO2Tq3zlg+Jz/4DlsiecruCA3I0AsIBbpMA6/dNrA=;
        fh=6y4vO5BGsYzpatGS0p2eo79ymQH84ZLJhMiUSKos/xw=;
        b=CPKUUCqZpPrE9Xv/HlT8jxmQmUP/aPquiFHsabQjcje8Mlc6pyvIlu/yyaDBQq1FXo
         bJxKvnlCnRTNU7CmbT7VdWSgkhnIgi8kEjUxZjH2Dh9r2FvVsmSJo+P1Cq26tXdSVaHY
         QOmycVt0Jj4o3QN830e1dGlE6tzD6boR4IHg2svMCMgeySQKUit2PdY5ENGO39blrLHb
         4Cj86U0qM/5rV8Zm0zTBjKX3pkrhTCEE6aTP5PetOuoAB6GzsufMCjWz7vrT3+vu4lii
         YBqO97HrRTXa0uEW62isSk836GrAlfuOGHT/Qh7ykyI2eGUn/fdiW9DjQK+Mk9IrhDsI
         DYHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512372; x=1799117172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fGfO2Tq3zlg+Jz/4DlsiecruCA3I0AsIBbpMA6/dNrA=;
        b=cUppDBtQ+BZ+b8H6FFzlBN1QMFZ8BMo7N7ti1U1fRkwMUPmmVgu2vWJXyRzHnAwcjX
         XHnbNkyOz1dT1nUqHG8CS2sYWTE+1iPNgDW11rF8OasJnktzSdiGNYxzoiB9QSZE9IKX
         3jG9sABIegFvMY6w1iwdElqgNeaAS6sYL4yJUg+CoWCjQJ8CizGPZ62V7/Fqo9CIsuPS
         wUUYQx5GGYVzSlcqs79qq166LDCH5JrPaDvhCR/hflY9AAEbimLApLR2qeRSBxEqK9tv
         pl6PFiHaHmRfTb6rzrIe0AxWJtlGqaOiHtRPxfVBYnxBJ2ADhf3G7aWyloHKcZKiysLg
         S6/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512372; x=1799117172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGfO2Tq3zlg+Jz/4DlsiecruCA3I0AsIBbpMA6/dNrA=;
        b=r0BjTaseQkzfNYtomkTd3u2iZpTyNEGPHtG1OhDREVrStvzs0JtH1MxIRbeurVZBVH
         Nh9IpFG5VwcB7bXmViunyk4NGJFWZyiOj9kTUwtPJHIFCGDLetmTx1z4RhXPEgPbrf4O
         3/ma6mCPUIphS3bli7FYJxs4M2OfE1qfizzXvwhrFFwGLY4k7vc0k9AAm5Tf1wiGMfgX
         KK+LdLCO7DA57kVV4ui0k82j8poluhc0bxS0XbxJaMX9Or/CzNZnx3QcJ9HuFsn3Znhe
         a9AVP70pRG2TodRHKmLDYy/dWMB4HEmk840D+Pwbl1r2qpBUFqr8I6lWWClwU1UspC14
         ZbYw==
X-Forwarded-Encrypted: i=1; AL+hErG2qJqPR/nimIPyXsIxDalnVglMn6cD7MveSx1oPDXUpRjqkmUSs5oQVWJy8RmbON4MuYx4ibjJweYB@vger.kernel.org
X-Gm-Message-State: AB4q+uHQr4cSDTyeJP+1N550oZ1A6T1vKcBCIHsTfTPXN+mJnYaOEpsg
	7TJaS027eWShSVNB4l37HmaysTDLDCtruy0xtKQCpF2jIJcxtrNfDkGENEBMmINUZzYKzTLkwZl
	GYuZeshTLc3PPtcrqRQna3xDtNHlAIgY=
X-Gm-Gg: AZFdTZft9UrPUaYilQ7zfn72FoQEWmNPOTA0/6gDSNF2ndjR+0tfPcP5e6DinRIukTs
	rOWF/PsVeRSBwol/LAVnKMiqHzvnc9G5koNrrpsHtBIdvLWLMQ+Qb132O2dv6XWwz/aR8LDXPIe
	iVJzM/szuhHSJXQbFAZJ89aVJAyIzyRnR6VDhAEocrNj8gDrkxVvnphbZcURUnmULCtKqsPtHU9
	FFlYlX3kSVNdxt+BYfjCsXh0U/TX4I5r1n1Kl9vSZorObpuDKLZ3WtT+ifP5kkMFQuzA9NDdBSa
	KNsn/95uTOoi+ZX2+knEU0GPpVVy4WOZNWC/AS6RowinUC9V+z14ZGkW40YpGU0o+IEcb1CC7+e
	znb+f0jE3zCxjS7CEe0Ec7QEQ7MAaxEu0REvV1FZ7n4x8ERQ1TzwTd8KAd4AV/dJZhk4dp8FMpj
	rDwQiJTLASGHnFl9eVrpuNEi8ngW/NnOWSc+F0OmY96lh5nxekNCrzD+iVYdIRVTxZDPT/fJBKx
	NqDV83+LZX46w/83Tq1g5SWDKhwMnPwmd7RkT4=
X-Received: by 2002:a05:622a:506:b0:560:796f:52e1 with SMTP id
 d75a77b69052e-5608f48d9f3mr388543271cf.52.1798512371798; Mon, 28 Dec 2026
 18:46:11 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-3-valentin@devling.xyz>
In-Reply-To: <20261228221204.3204097-3-valentin@devling.xyz>
From: Austin Schuh <austin.linux@gmail.com>
Date: Mon, 28 Dec 2026 18:46:00 -0800
X-Gm-Features: Aa3M54rs0ilxhM3LGrpW2KYJuZln95cR3f9DVfBl3HLQNg0Vqul9N-pQqlPvznI
Message-ID: <CABsbf=EDTo5uoFqOvxVd_gVRpQGMgJgMbDVXkxUP6oMUS93Zmw@mail.gmail.com>
Subject: Re: [PATCH net 2/3] sctp: do not queue a partial delivery event on a
 closed socket
To: "Valentin D'Emmanuele" <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:12=E2=80=AFPM Valentin D'Emmanuele
<valentin@devling.xyz> wrote:
>
> When an association fails during partial delivery, the abort_pd()
> functions queue SCTP_PARTIAL_DELIVERY_ABORTED even on a closed socket.
> Nobody reads it. It holds a reference on the association, and that one on
> the socket, so neither is ever freed, and the port stays in use.
>
> Only programs that subscribed to SCTP_PARTIAL_DELIVERY_EVENT are affected=
,
> which is off by default.
>
> Do not queue it on a closed socket, like sctp_ulpq_tail_event() with the
> other events.

Thanks!  I was gearing up to write something similar, glad to see this seri=
es.

Tested-by: Austin Schuh <austin.linux@gmail.com>
