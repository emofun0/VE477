// define your only data structure here, you may define dictionary, elements,
// etc...
#include <stdlib.h>

struct element
{
    int key;
    int value;
    struct element *prev;
    struct element *next;
};


struct dictionary
{
    struct element *head;
    struct element *tail;
};


void *initializer() {
    struct dictionary* dic = (struct dictionary*) malloc(2 * sizeof(struct element*));
    dic->head = NULL;
    dic->tail = NULL;
    return dic;
}

void *search(void *dictionary, int key) {
    if (dictionary == NULL) {
        return NULL;
    }
    struct dictionary* d = (struct dictionary*) dictionary;
    struct element* p = d->head;
    while (p != NULL) {
        if (p->key == key) {
            break;
        }
        p = p->next;
    }
    return p;
}

void insert(void *dictionary, int key, int value) {
    if (dictionary == NULL) {
        return;
    }
    struct dictionary* d = (struct dictionary*) dictionary;
    struct element* p = d->head;
    struct element* pnew = (struct element*)malloc(2 * sizeof(int) + 2 * sizeof(struct element*));
    pnew->key = key; pnew->value = value; pnew->prev = NULL; pnew->next = NULL;
    if (p == NULL) {
        p = pnew;
        d->head = p;
        d->tail = p;
    } else {
        while (p->key < key) {
            p = p->next;
            if (p == NULL) {
                pnew->prev = d->tail;
                d->tail->next = pnew;
                d->tail = pnew;
                return;
            }
        }
        if (p->key == key) {
            p->value = value;
            free(pnew);
            return;
        }
        if (p->prev == NULL) {
            p->prev = pnew;
            pnew->next = p;
            d->head = pnew;
            return;
        }
        struct element* tmp = p->prev;
        pnew->prev = tmp;
        pnew->next = p;
        p->prev = pnew;
        tmp->next = pnew;
    }
    return;
}

void delete(void *dictionary, int key) {
    if (dictionary == NULL) {
        return;
    }
    struct dictionary* d = (struct dictionary*) dictionary;
    struct element* p = search(d, key);
    if (p == NULL) {
        return;
    }
    if (p->prev == NULL) {
        if (p->next == NULL) {
            d->head = NULL;
            d->tail = NULL;
            free(p);
            return;
        }
        d->head = p->next;
        d->head->prev = NULL;
        free(p);
        return;
    } else if (p->next == NULL) {
        d->tail = p->prev;
        d->tail->next = NULL;
        free(p);
        return;
    } else {
        p->prev->next = p->next;
        p->next->prev = p->prev;
        free(p);
    }
}

void *minimum(void *dictionary) {
    if (dictionary == NULL) {
        return NULL;
    }
    struct dictionary* d = (struct dictionary*) dictionary;
    return d->head;
}

void *maximum(void *dictionary) {
    if (dictionary == NULL) {
        return NULL;
    }
    struct dictionary* d = (struct dictionary*) dictionary;
    return d->tail;
}

void *predecessor(void *dictionary, int key) {
    if (dictionary == NULL) {
        return NULL;
    }
    struct dictionary* d = (struct dictionary*) dictionary;
    struct element* p = search(d, key);
    if (p == NULL) {
        return NULL;
    }
    return p->prev;
}

void *successor(void *dictionary, int key) {
    if (dictionary == NULL) {
        return NULL;
    }
    struct dictionary* d = (struct dictionary*) dictionary;
    struct element* p = search(d, key);
    if (p == NULL) {
        return NULL;
    }
    return p->next;
}

int getkey(void *element) {
    if (element != NULL) {
        struct element* p = (struct element*) element;
        return p->key;
    } else {
        return __INT_MAX__;
    }
}

int getvalue(void *element) {
    if (element != NULL) {
        struct element* p = (struct element*) element;
        return p->value;
    } else {
        return __INT_MAX__;
    }
}

void free_dict(void *dictionary) {
    if (dictionary == NULL) {
        return;
    }
    struct dictionary* d = (struct dictionary*) dictionary;
    while (d->head != NULL) {
        struct element* p = d->head;
        d->head = p->next;
        free(p);
    }
    free(d);
}
